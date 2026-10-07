From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/monero: document keeping rpc.password out of the Nix store
Date: Wed, 07 Oct 2026 05:37:22 +0000
Message-ID: <569891.rc4203453004@nixpkgs.nixlore.dev>
In-Reply-To: <569891.patch.f8cf1964010e@nixpkgs.nixlore.dev>
References: <569891@nixpkgs.nixlore.dev> <569891.patch.f8cf1964010e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569891#discussion_r4203453004
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/monero.nix b/nixos/modules/services/networking/monero.nix
> @@ -240,12 +247,12 @@ in
> [...]
> -          MINING_ADDRESS=888tNkZrPN6JsEgekjMnABU4TBzc2Dt29EPAvkRxbANsAnjyPbb3iQ1YBRk1UXcdRsiKc9dhwMVgN5S9cQUiyoogDavup3H
> +          MONERO_RPC_PASSWORD=correct-horse-battery-staple
>            ```
>  
>            ```
>            # Service config
> -          services.monero.mining.address = "$MINING_ADDRESS";
> +          services.monero.rpc.password = "$MONERO_RPC_PASSWORD";

I think you can can both examples.
