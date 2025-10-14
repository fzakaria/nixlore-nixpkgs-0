From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] lomiri.*: Fix CMake 4 compat
Date: Tue, 14 Oct 2025 19:20:41 +0000
Message-ID: <450821.rc2430190997@nixpkgs.nixlore.dev>
In-Reply-To: <450821.patch.4aff74ea960d@nixpkgs.nixlore.dev>
References: <450821@nixpkgs.nixlore.dev> <450821.patch.4aff74ea960d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450821#discussion_r2430190997
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/development/qtmir/default.nix b/pkgs/desktops/lomiri/development/qtmir/default.nix
> @@ -37,51 +36,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  patches = [
> -    # Mir 2.15 compatibility patch
> -    # Remove when https://gitlab.com/ubports/development/core/qtmir/-/merge_requests/70 merged into branch
> -    (fetchpatch {
> -      name = "0001-qtmir-Update-for-Mir-2.15-removals.patch";
> -      url = "https://gitlab.com/ubports/development/core/qtmir/-/commit/ead5cacd4d69094ab956627f4dd94ecaff1fd69e.patch";
> -      hash = "sha256-hUUUnYwhNH3gm76J21M8gA5okaRd/Go03ZFJ4qn0JUo=";
> -    })

this one is not merged yet, is the removal intentional? (the other 3 PRs are merged)
