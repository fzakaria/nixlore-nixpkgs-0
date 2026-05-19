From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] python3: 3.13 -> 3.14
Date: Tue, 19 May 2026 03:38:13 +0000
Message-ID: <521373.rc3263498757@nixpkgs.nixlore.dev>
In-Reply-To: <521373.patch.7b235832bc29@nixpkgs.nixlore.dev>
References: <521373@nixpkgs.nixlore.dev> <521373.patch.7b235832bc29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521373#discussion_r3263498757
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/af/afew/package.nix b/pkgs/by-name/af/afew/package.nix
> @@ -19,7 +19,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
>  
>    nativeBuildInputs = with python3Packages; [
>      sphinxHook
> -    setuptools
> +    setuptools_80
>      setuptools-scm

Doesn't setuptools-scm propagate setuptools?
