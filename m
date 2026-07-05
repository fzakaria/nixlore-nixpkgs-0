From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqlobject: remove paste from dependencies
Date: Sun, 05 Jul 2026 13:18:16 +0000
Message-ID: <538451.rc3524960227@nixpkgs.nixlore.dev>
In-Reply-To: <538451.rc3524039594@nixpkgs.nixlore.dev>
References: <538451@nixpkgs.nixlore.dev> <538451.rc3524039594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538451#discussion_r3524960227
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paste/default.nix b/pkgs/development/python-modules/paste/default.nix
> @@ -45,6 +45,7 @@ buildPythonPackage rec {
>    pythonNamespaces = [ "paste" ];
>  
>    meta = {
> +    broken = lib.versionAtLeast setuptools.version "82"; # https://github.com/pasteorg/paste/pull/105

Oh, we need pkg_resources, not setuptools ...
