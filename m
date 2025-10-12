From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pingus: unstable-0.7.6.0.20191104 -> 0.7.6-unstable-2025-07-21
Date: Sun, 12 Oct 2025 10:46:23 +0000
Message-ID: <451098.rc2423516557@nixpkgs.nixlore.dev>
In-Reply-To: <451098.rc2423400692@nixpkgs.nixlore.dev>
References: <451098@nixpkgs.nixlore.dev> <451098.rc2423400692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451098#discussion_r2423516557
X-GitHub-Login: SchweGELBin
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

Alright, I'll rework those version names.

I forgot the dashes in the date and th 0 at the start for packages without a tag yet.

I've taken them from the CMakeLists.txt files e.g. `project(pingus VERSION 0.8.0)`.
But if you say that the latest tag should be used, I can do that.

Pingus for example has a `release-0.7.7` branch, but I built upon master.
That is why I thought that choosing 0.8.0 would make more sense.
