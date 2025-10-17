module my_coin::my_coin{
    use sui::coin::{self, TreasuryCap};
    use sui::tx_context::{sender, TxContext};
    use sui::transfer;
    use sui::option;
    use sui:url::{self,  Url};

    struct MY_COIN has drop{}


    fun init(otw: MY_COIN, ctx: &mut TxContext){
        let treasury_cap = create_currency(otw, ctx);
        transfer::public_transfer(treasury_cap, sender(ctx)) 
    }

    fun create_currency<T: drop>(otw: T,ctx: &mut TxContext): TreasuryCap<T>{

        let url = url::new_unsafe_from_bytes(b""https://iamtzar.com/wp-content/uploads/2025/08/01.png"");

        let (treasury_cap, metadata) = coin::create_currency(

            otw, 9,
            b"MC",
            b"My First Coin",
            b"In SUI builder",
            option::some(url),
            ctx
        );
        transfer::public_freeze_object(metadata);
        treasury_cap

    }

    public entry fun mint(
        c: &mut TreasuryCap<MY_COIN>,
        amount: u64,
        recipient: address,
        ctx: &mut TxContext
    ){
        coin::mint_and_transfer(c, amount, recipient, ctx);
    }

    #[test_only]
    public fun init_for_test(ctx: &mut TxContext){
        init(MY_COIN{}, ctx);
    }
}

