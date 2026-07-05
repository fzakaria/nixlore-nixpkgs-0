From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.05] ci: update pinned
Date: Sun, 05 Jul 2026 16:46:39 +0000
Message-ID: <538699.rc3525250636@nixpkgs.nixlore.dev>
In-Reply-To: <538699.rc3525194931@nixpkgs.nixlore.dev>
References: <538699@nixpkgs.nixlore.dev> <538699.rc3525194931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538699#discussion_r3525250636
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/release.nix b/lib/tests/release.nix
> @@ -9,7 +9,6 @@
>    pkgsBB ? pkgs.pkgsBuildBuild,
>    nix ? pkgs-nixVersions.stable,
>    nixVersions ? [
> -    pkgs-nixVersions.nix_2_28

If this should be done, it should be done on stable and then backported, right?
