From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.virtualenv-clone: fix build
Date: Sat, 11 Jul 2026 14:03:20 +0000
Message-ID: <540747.rc3564323877@nixpkgs.nixlore.dev>
In-Reply-To: <540747.rc3564268654@nixpkgs.nixlore.dev>
References: <540747@nixpkgs.nixlore.dev> <540747.rc3564268654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540747#discussion_r3564323877
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/virtualenv-clone/default.nix b/pkgs/development/python-modules/virtualenv-clone/default.nix
> @@ -19,6 +20,14 @@ buildPythonPackage (finalAttrs: {
>      hash = "sha256-qrN74IwLRqiVPxU8gVhdiM34yBmiS/5ot07uroYPDVw=";
>    };
>  
> +  patches = [
> +    (fetchpatch2 {

Done, thanks! Vendored the patch and linked.
