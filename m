From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jupyterlab: 4.5.8 -> 4.5.10
Date: Thu, 06 Aug 2026 11:01:20 +0000
Message-ID: <549820.rc3728222151@nixpkgs.nixlore.dev>
In-Reply-To: <549820.patch.9bdc1c94550f@nixpkgs.nixlore.dev>
References: <549820@nixpkgs.nixlore.dev> <549820.patch.9bdc1c94550f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549820#discussion_r3728222151
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyterlab/default.nix b/pkgs/development/python-modules/jupyterlab/default.nix
> @@ -23,15 +23,15 @@
>  
>  buildPythonPackage (finalAttrs: {
>    pname = "jupyterlab";
> -  version = "4.5.8";
> +  version = "4.5.9";

I actually noticed there is 4.5.10. Not sure if that has an advantage over 4.5.9.
