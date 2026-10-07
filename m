From: "EnovaMaker" <EnovaMaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/monero: document keeping rpc.password out of the Nix store
Date: Wed, 07 Oct 2026 19:22:30 +0000
Message-ID: <569891.rc4211026101@nixpkgs.nixlore.dev>
In-Reply-To: <569891.rc4203453004@nixpkgs.nixlore.dev>
References: <569891@nixpkgs.nixlore.dev> <569891.rc4203453004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569891#discussion_r4211026101
X-GitHub-Login: EnovaMaker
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

Thanks, my mistake. Both examples are back, and the RPC password is added next to the mining address in each. I rebuilt the NixOS manual from the branch again and checked that both options render.

Disclosure: this comment was drafted with LLM assistance (Claude, via Claude Code). The manual build behind it was run locally by me and I'm accountable for the claims in it.
