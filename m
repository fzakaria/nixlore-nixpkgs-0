From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Don't stabilize fetchpatch GitHub compare URLs, mostly revert #509752
Date: Wed, 15 Apr 2026 05:16:43 +0000
Message-ID: <510147.rc3084136908@nixpkgs.nixlore.dev>
In-Reply-To: <510147.patch.7c7fa82b6c27@nixpkgs.nixlore.dev>
References: <510147@nixpkgs.nixlore.dev> <510147.patch.7c7fa82b6c27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510147#discussion_r3084136908
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amd-ucodegen/package.nix b/pkgs/by-name/am/amd-ucodegen/package.nix
> @@ -25,8 +25,8 @@ stdenv.mkDerivation (finalAttrs: {
>      # instead of processor ID
>      (fetchpatch {
>        name = "validate-family-not-id.patch";
> -      url = "https://github.com/AndyLavr/amd-ucodegen/compare/0d34b54e396ef300d0364817e763d2c7d1ffff02...dobo90:amd-ucodegen:7a3c51e821df96910ecb05b22f3e4866b4fb85b2.diff?full_index=1";
> -      hash = "sha256-kbvpiizfVq+DoX9lr9gyX49I7vrZX460Xs9l5vAPUa4=";
> +      url = "https://github.com/AndyLavr/amd-ucodegen/compare/0d34b54e396ef300d0364817e763d2c7d1ffff02...dobo90:amd-ucodegen:7a3c51e821df96910ecb05b22f3e4866b4fb85b2.patch";

This is not using fetchpatch2?
