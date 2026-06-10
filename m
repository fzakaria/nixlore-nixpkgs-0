From: "ahoneybun" <ahoneybun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uefi-firmware-parser: add setuptools-scm to build dependencies
Date: Wed, 10 Jun 2026 19:36:25 +0000
Message-ID: <530407.rc3391018162@nixpkgs.nixlore.dev>
In-Reply-To: <530407.rc3390968378@nixpkgs.nixlore.dev>
References: <530407@nixpkgs.nixlore.dev> <530407.rc3390968378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530407#discussion_r3391018162
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uefi-firmware-parser/default.nix b/pkgs/development/python-modules/uefi-firmware-parser/default.nix
> @@ -21,6 +22,7 @@ buildPythonPackage (finalAttrs: {
>  
>    build-system = [
>      setuptools
> +    setuptools-scm
>      wheel

I can confirm that it builds fine with wheel removed so I have done that in my latest commit (squashed it into one).
