From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tauon: 8.0.1 -> 8.1.4
Date: Wed, 20 Aug 2025 16:23:06 +0000
Message-ID: <429112.rc2288679618@nixpkgs.nixlore.dev>
In-Reply-To: <429112.patch.299b23c0e130@nixpkgs.nixlore.dev>
References: <429112@nixpkgs.nixlore.dev> <429112.patch.299b23c0e130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429112#discussion_r2288679618
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysdl3/default.nix b/pkgs/development/python-modules/pysdl3/default.nix
> @@ -19,18 +19,18 @@
> [...]
>      else
>        throw "PySDL3 does not support ${stdenv.hostPlatform.uname.system}";
>    lib_ext = stdenv.hostPlatform.extensions.sharedLibrary;
>  in
>  buildPythonPackage rec {
>    pname = "pysdl3";
> -  version = "0.9.8b1";
> +  version = "0.9.8b7";

`0.9.8b8` is out now.
