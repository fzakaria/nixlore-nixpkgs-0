From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.nixfmt: drop
Date: Wed, 19 Aug 2026 13:36:39 +0000
Message-ID: <554040.rc3813455295@nixpkgs.nixlore.dev>
In-Reply-To: <554040.rc3811745091@nixpkgs.nixlore.dev>
References: <554040@nixpkgs.nixlore.dev> <554040.rc3811745091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554040#discussion_r3813455295
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/regenerate-hackage-packages.sh b/maintainers/scripts/haskell/regenerate-hackage-packages.sh
> @@ -102,7 +102,7 @@ run_hackage2nix
>  
>  fi
>  
> -nixfmt pkgs/development/haskell-modules/hackage-packages.nix
> +nix-shell --run 'treefmt pkgs/development/haskell-modules/hackage-packages.nix'

(dropped as this PR isn't the place to have the debate, but I'd still appreciate further elaboration)
