From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages: various fixes
Date: Wed, 29 Jul 2026 22:13:43 +0000
Message-ID: <545322.rc3678378577@nixpkgs.nixlore.dev>
In-Reply-To: <545322.patch.36c0328dfd51@nixpkgs.nixlore.dev>
References: <545322@nixpkgs.nixlore.dev> <545322.patch.36c0328dfd51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545322#discussion_r3678378577
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scanpy/default.nix b/pkgs/development/python-modules/scanpy/default.nix
> @@ -64,15 +64,15 @@
>  
>  buildPythonPackage (finalAttrs: {
>    pname = "scanpy";
> -  version = "1.12.2";
> +  version = "1.12.3";

just checking, PR title says 1.13.0a1 ?
