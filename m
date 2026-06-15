From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixtamal:_1.6.0_=E2=86=92_1.7.0?=
Date: Mon, 15 Jun 2026 18:43:30 +0000
Message-ID: <531970.rc3415761896@nixpkgs.nixlore.dev>
In-Reply-To: <531970.rc3414643533@nixpkgs.nixlore.dev>
References: <531970@nixpkgs.nixlore.dev> <531970.rc3414643533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531970#discussion_r3415761896
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixtamal/package.nix b/pkgs/by-name/ni/nixtamal/package.nix
> @@ -39,9 +43,8 @@ ocamlPackages.buildDunePackage (finalAttrs: {
>      python3Packages.docutils
>      python3Packages.pygments

While this would be still a correct packaging, we generally want to avoid optional dependencies as keeping track of multiple configurations is a maintainer headache. installShellFiles is just a setup hook so it doesn't really add much weight to have it included always.
