From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retoswap: init at 1.2.2
Date: Sat, 03 Jan 2026 19:27:00 +0000
Message-ID: <476674.rc2659100806@nixpkgs.nixlore.dev>
In-Reply-To: <476674.patch.d2e0c572bed9@nixpkgs.nixlore.dev>
References: <476674@nixpkgs.nixlore.dev> <476674.patch.d2e0c572bed9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476674#discussion_r2659100806
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/retoswap/package.nix b/pkgs/by-name/re/retoswap/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +      EOF
> +    '';
> +
> +    meta = with pkgs.lib; {
> +      description = "RetoSwap — P2P Monero decentralized exchange (DEX)";
> +      homepage = "https://retoswap.com";
> +      license = licenses.agpl3Only;
> +      maintainers = [];

Are you willing to maintain this package within nixpkgs? We already have many packages without a maintainer.

```suggestion
      maintainers = with lib.maintainers; [ /* add yourself here */ ];
```
See https://github.com/NixOS/nixpkgs/tree/master/maintainers/README.md for more information
