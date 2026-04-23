From: "SystematicError" <SystematicError@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyschemes: unstable-2017-11-08 -> 0-unstable-2022-09-12
Date: Thu, 23 Apr 2026 19:18:28 +0000
Message-ID: <511645.rc3133222797@nixpkgs.nixlore.dev>
In-Reply-To: <511645.rc3110043226@nixpkgs.nixlore.dev>
References: <511645@nixpkgs.nixlore.dev> <511645.rc3110043226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511645#discussion_r3133222797
X-GitHub-Login: SystematicError
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyschemes/default.nix b/pkgs/development/python-modules/pyschemes/default.nix
> @@ -3,29 +3,20 @@
> [...]
>    pytestCheckHook,
> -  fetchpatch,
>  }:
>  
>  buildPythonPackage {
>    pname = "pyschemes";
> -  version = "unstable-2017-11-08";
> +  version = "unstable-2022-09-12";

Oops didn't notice the package version wasn't correctly formatted, nice catch! I've amended my commit to fix this.


As for migrating to pyproject, I suppose I'll take a crack at that in a new PR after this?
