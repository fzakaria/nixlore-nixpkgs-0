From: "bepz" <bepz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cppheaderparser: migrate to pyproject
Date: Sun, 19 Jul 2026 11:44:15 +0000
Message-ID: <543210.rc3610481475@nixpkgs.nixlore.dev>
In-Reply-To: <543210.rc3610458641@nixpkgs.nixlore.dev>
References: <543210@nixpkgs.nixlore.dev> <543210.rc3610458641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543210#discussion_r3610481475
X-GitHub-Login: bepz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cppheaderparser/default.nix b/pkgs/development/python-modules/cppheaderparser/default.nix
> @@ -3,19 +3,22 @@
>    fetchPypi,
>    ply,
>    lib,
> +  setuptools,
>  }:
>  
>  buildPythonPackage rec {

Already did so :) Just couldn't push because Airport Wifi wouldn't let me connect :(
