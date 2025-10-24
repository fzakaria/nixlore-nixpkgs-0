From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: fix executables built for ghcjs
Date: Fri, 24 Oct 2025 23:42:02 +0000
Message-ID: <451527.rc2462223259@nixpkgs.nixlore.dev>
In-Reply-To: <451527.rc2426017081@nixpkgs.nixlore.dev>
References: <451527@nixpkgs.nixlore.dev> <451527.rc2426017081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451527#discussion_r2462223259
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -239,6 +239,10 @@
>            hash = "sha256-sb+AHdkGkCu8MW0xoQIpD5kEc0zYX8udAMDoC+TWc0Q=";
>          })
>        ]
> +      ++ lib.optionals stdenv.targetPlatform.isGhcjs [

https://github.com/NixOS/nixpkgs/pull/455401
