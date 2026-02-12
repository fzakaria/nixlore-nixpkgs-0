From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quadprogpp: rename from QuadProgpp
Date: Thu, 12 Feb 2026 08:27:41 +0000
Message-ID: <489663.rc2797425849@nixpkgs.nixlore.dev>
In-Reply-To: <489663.rc2797389498@nixpkgs.nixlore.dev>
References: <489663@nixpkgs.nixlore.dev> <489663.rc2797389498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489663#discussion_r2797425849
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -337801,11 +337801,11 @@ self: {
> [...]
>        ];
> -      librarySystemDepends = [ QuadProgpp ];
> +      librarySystemDepends = [ quadprogpp ];
>        description = "Bindings to the QuadProg++ quadratic programming library";
>        license = lib.licenses.bsd3;
>      }
> -  ) { inherit (pkgs) QuadProgpp; };
> +  ) { inherit (pkgs) quadprogpp; };

https://github.com/NixOS/cabal2nix/pull/695
