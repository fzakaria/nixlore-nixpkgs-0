From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] checkPhaseThreadLimitHook: rename from openmpCheckPhaseHook, set more thread env vars
Date: Thu, 09 Jul 2026 22:13:55 +0000
Message-ID: <539853.rc3555146019@nixpkgs.nixlore.dev>
In-Reply-To: <539853.patch.1d0579657427@nixpkgs.nixlore.dev>
References: <539853@nixpkgs.nixlore.dev> <539853.patch.1d0579657427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539853#discussion_r3555146019
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/1.nix b/pkgs/development/python-modules/numpy/1.nix
> @@ -112,7 +112,7 @@ buildPythonPackage (finalAttrs: {
>    ];
>  
>    propagatedNativeBuildInputs = [
> -    openmpCheckPhaseHook
> +    checkPhaseThreadLimitHook

Here too.
