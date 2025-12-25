From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ieda: 0.1.0-unstable-2025-11-08 -> 0.1.0-unstable-2025-12-16
Date: Thu, 25 Dec 2025 01:51:44 +0000
Message-ID: <471311.rc2646425525@nixpkgs.nixlore.dev>
In-Reply-To: <471311.rc2646364017@nixpkgs.nixlore.dev>
References: <471311@nixpkgs.nixlore.dev> <471311.rc2646364017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471311#discussion_r2646425525
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ie/ieda/package.nix b/pkgs/by-name/ie/ieda/package.nix
> @@ -43,14 +43,6 @@ let
> [...]
> -      # Comment out the iCTS test cases that will fail due to some linking issues on aarch64-linux
> -      (fetchpatch {
> -        url = "https://github.com/Emin017/iEDA/commit/87c5dded74bc452249e8e69f4a77dd1bed7445c2.patch";
> -        hash = "sha256-1Hd0DYnB5lVAoAcB1la5tDlox4cuQqApWDiiWtqWN0Q=";
> -      })
> -      # Fix CMake version requirement to support newer CMake versions,
> -      # Should be removed once upstream fixed it.
> -      ./fix-cmake-require.patch

Thank you for pointing this out! I’ve already fixed it.
