From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nengo-gui: 0.4.9 -> 0.6.0
Date: Wed, 02 Dec 2026 09:00:48 +0000
Message-ID: <526618.rc4767025589@nixpkgs.nixlore.dev>
In-Reply-To: <526618.patch.28e92484ee91@nixpkgs.nixlore.dev>
References: <526618@nixpkgs.nixlore.dev> <526618.patch.28e92484ee91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526618#discussion_r4767025589
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nengo-gui/package.nix b/pkgs/by-name/ne/nengo-gui/package.nix
> @@ -6,14 +6,14 @@
>  
>  python3Packages.buildPythonPackage rec {
>    pname = "nengo-gui";
> -  version = "0.4.9";
> +  version = "0.6.0";
>    format = "setuptools";

Nowadays using upstream's https://github.com/nengo/nengo-gui/blob/master/pyproject.toml with Nixpkgs' `pyproject = true;` & `setuptools` in `build-system` is a more common approach.
