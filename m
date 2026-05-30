From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages.haskell-language-server: fix or bump deps
Date: Sat, 30 May 2026 23:02:37 +0000
Message-ID: <525752.rc3329436350@nixpkgs.nixlore.dev>
In-Reply-To: <525752.rc3328537260@nixpkgs.nixlore.dev>
References: <525752@nixpkgs.nixlore.dev> <525752.rc3328537260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525752#discussion_r3329436350
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -169,25 +169,20 @@ with haskellLib;
> [...]
> -            lsp-types = self.lsp-types_2_4_0_0;
> -          }
> -        );
> -    lsp-types = self.lsp-types_2_4_0_0;
> -  };
> +  hie-bios = self.hie-bios_0_19_0;
> +
> +  lsp = self.lsp_2_8_0_0;

Right, I think I added constraints manually in `main.yaml` a few weeks ago since HLS wasn't compatible yet.
