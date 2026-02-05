From: "CrazyChaoz" <CrazyChaoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow-lite: 2.13.0 -> 2.20.0, switch build to cmake
Date: Thu, 05 Feb 2026 14:13:48 +0000
Message-ID: <463497.rc2769398621@nixpkgs.nixlore.dev>
In-Reply-To: <463497.rc2599825858@nixpkgs.nixlore.dev>
References: <463497@nixpkgs.nixlore.dev> <463497.rc2599825858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463497#discussion_r2769398621
X-GitHub-Login: CrazyChaoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/farmhash/package.nix b/pkgs/by-name/fa/farmhash/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  fetchpatch,
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "farmhash";
> +  version = "1.1-${lib.substring 0 8 src.rev}";

well, its technically not the latest date, it is a fork that fixes the build for modern C++, and thus we thought it should not be confused with an upstream timestamp, especially since the upstream repo is archived for ~3 years now, and the fork is ~8 years old
