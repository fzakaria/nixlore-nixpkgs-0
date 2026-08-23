From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.hasktorch: jailbreak
Date: Sun, 23 Aug 2026 15:57:01 +0000
Message-ID: <554074.rc3838938377@nixpkgs.nixlore.dev>
In-Reply-To: <554074.rc3810737479@nixpkgs.nixlore.dev>
References: <554074@nixpkgs.nixlore.dev> <554074.rc3810737479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554074#discussion_r3838938377
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1928,6 +1928,8 @@ with haskellLib;
>      doJailbreak
>    ];
>  
> +  ghc-typelits-extra = dontCheck super.ghc-typelits-extra;

Sorry for not having been explicit here: I was/am looking for a *code* comment.
