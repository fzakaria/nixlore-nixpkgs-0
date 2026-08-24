From: "Ai-Ya-Ya" <Ai-Ya-Ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.hasktorch: jailbreak
Date: Mon, 24 Aug 2026 12:04:27 +0000
Message-ID: <554074.rc3843267929@nixpkgs.nixlore.dev>
In-Reply-To: <554074.rc3810737479@nixpkgs.nixlore.dev>
References: <554074@nixpkgs.nixlore.dev> <554074.rc3810737479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554074#discussion_r3843267929
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1928,6 +1928,8 @@ with haskellLib;
>      doJailbreak
>    ];
>  
> +  ghc-typelits-extra = dontCheck super.ghc-typelits-extra;

Apologies, I understood that I should push a code comment, but I delayed just in case there did exist a Nix workaround that wasn't just disabling tests. 

Your response suggests there isn't one, so I'll make the relevant rebase/comment changes shortly.
