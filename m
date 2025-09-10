From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: Make gccgo look like go
Date: Wed, 10 Sep 2025 15:38:35 +0000
Message-ID: <430137.rc2337173064@nixpkgs.nixlore.dev>
In-Reply-To: <430137.rc2334565311@nixpkgs.nixlore.dev>
References: <430137@nixpkgs.nixlore.dev> <430137.rc2334565311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430137#discussion_r2337173064
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9772,6 +9772,10 @@ with pkgs;
>      go = buildPackages.go_1_25;
>    };
>  
> +  buildGccGoModule = callPackage ../build-support/go/module.nix {
> +    go = buildPackages.gccgo;
> +  };
> +

Alrighty, will drop for now.
