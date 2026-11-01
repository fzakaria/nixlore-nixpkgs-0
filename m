From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.misoc: 0.12-unstable-2025-10-03 -> 0.12-unstable-2026-10-02
Date: Sun, 01 Nov 2026 09:48:36 +0000
Message-ID: <580918.rc4434957888@nixpkgs.nixlore.dev>
In-Reply-To: <580918.rc4427624016@nixpkgs.nixlore.dev>
References: <580918@nixpkgs.nixlore.dev> <580918.rc4427624016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580918#discussion_r4434957888
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/misoc/default.nix b/pkgs/development/python-modules/misoc/default.nix
> @@ -38,6 +39,15 @@ buildPythonPackage {
>      numpy
>    ];
>  
> +  disabledTestFiles = [

It doesn't :/:

https://github.com/NixOS/nixpkgs/blob/4b86c3446168275a695ce789526524327de71908/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh#L1-L31

And also the CLI doesn't have any skip test functionality:

https://docs.python.org/3/library/unittest.html#command-line-interface
