From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pingus: unstable-0.7.6.0.20191104 -> 0.7.6-unstable-2025-07-21
Date: Sun, 12 Oct 2025 08:18:39 +0000
Message-ID: <451098.rc2423400692@nixpkgs.nixlore.dev>
In-Reply-To: <451098.patch.392900bf7624@nixpkgs.nixlore.dev>
References: <451098@nixpkgs.nixlore.dev> <451098.patch.392900bf7624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451098#discussion_r2423400692
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pingus/package.nix b/pkgs/by-name/pi/pingus/package.nix
> @@ -1,55 +1,87 @@
> [...]
> +  wstsound,
> +  xdgcpp,
>  }:
> +
>  stdenv.mkDerivation {
>    pname = "pingus";
> -  version = "unstable-0.7.6.0.20191104";
> +  version = "unstable-0.8.0-20250721";

According to https://github.com/NixOS/nixpkgs/tree/0b4defa2584313f3b781240b29d61f6f9f7e0df3/pkgs#versioning , the `version` should probably read `0.7.6-unstable-2025-07-21`, since 0.7.6 is the latest published version and the revision used is based on that version.

The other package's version should be adapted likewise.
