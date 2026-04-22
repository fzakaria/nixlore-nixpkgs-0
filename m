From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pynmeagps: 1.1.2 -> 1.1.4
Date: Wed, 22 Apr 2026 19:32:32 +0000
Message-ID: <512381.rc3126443054@nixpkgs.nixlore.dev>
In-Reply-To: <512381.patch.e3fd146cc74d@nixpkgs.nixlore.dev>
References: <512381@nixpkgs.nixlore.dev> <512381.patch.e3fd146cc74d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512381#discussion_r3126443054
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynmeagps/default.nix b/pkgs/development/python-modules/pynmeagps/default.nix
> @@ -9,14 +9,14 @@
>  
>  buildPythonPackage (finalAttrs: {
>    pname = "pynmeagps";
> -  version = "1.1.2";
> +  version = ".1.1.3";

Uh we should get rid of the extra dot.
