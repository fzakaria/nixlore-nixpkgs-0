From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-socks: 2.8.0 -> 2.8.1
Date: Thu, 12 Mar 2026 15:00:31 +0000
Message-ID: <495522.rc2925279166@nixpkgs.nixlore.dev>
In-Reply-To: <495522.rc2925254805@nixpkgs.nixlore.dev>
References: <495522@nixpkgs.nixlore.dev> <495522.rc2925254805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495522#discussion_r2925279166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-socks/default.nix b/pkgs/development/python-modules/python-socks/default.nix
> @@ -43,25 +44,24 @@ buildPythonPackage rec {
>      anyio = [ anyio ];
>    };
>  
> -  doCheck = false; # requires tiny_proxy module

> This may increase the evaluation time.

Only ever so slightly but you probably mean build time to which the general answer is: it is worth it, as we want to know if things work beforehand and when updating things especially and super extra especially in python.
