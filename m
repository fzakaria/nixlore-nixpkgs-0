From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.{compiler,packages}.microhs: init at 0.15.4.0
Date: Sun, 07 Dec 2025 16:32:29 +0000
Message-ID: <460845.rc2596429419@nixpkgs.nixlore.dev>
In-Reply-To: <460845.patch.e805baacb77b@nixpkgs.nixlore.dev>
References: <460845@nixpkgs.nixlore.dev> <460845.patch.e805baacb77b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460845#discussion_r2596429419
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/microhs/common.nix b/pkgs/development/compilers/microhs/common.nix
> @@ -0,0 +1,90 @@
> [...]
> +      args
> +      microcabal-stage1
> +      microhs-stage1
> +      cpphs
> +      ;
> +  };
> +
> +  microcabal-stage1 = buildPackages.callPackage ../../tools/haskell/microcabal/${mcabalVersion}.nix {

The question is whether it would be better to keep everything in a single dir.
