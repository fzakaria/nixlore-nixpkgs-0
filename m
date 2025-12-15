From: "StarryReverie" <StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.timegap: init
Date: Mon, 15 Dec 2025 02:15:27 +0000
Message-ID: <470880.rc2617747698@nixpkgs.nixlore.dev>
In-Reply-To: <470880.patch.64349502d06c@nixpkgs.nixlore.dev>
References: <470880@nixpkgs.nixlore.dev> <470880.patch.64349502d06c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470880#discussion_r2617747698
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/timegap/package.nix b/pkgs/by-name/ti/timegap/package.nix
> @@ -0,0 +1,24 @@
> +{ lib, stdenv, fetchurl, meson, ninja }:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "timegap";
> +  version = "8a822d4c21";

Pleas change the version string to fit the [version specification](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning). In this case, it should be `0-unstable-2025-12-12`.
