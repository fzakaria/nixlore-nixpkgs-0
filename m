From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyschemes: unstable-2017-11-08 -> 0-unstable-2022-09-12
Date: Mon, 20 Apr 2026 10:46:33 +0000
Message-ID: <511645.rc3110056793@nixpkgs.nixlore.dev>
In-Reply-To: <511645.rc3110043226@nixpkgs.nixlore.dev>
References: <511645@nixpkgs.nixlore.dev> <511645.rc3110043226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511645#discussion_r3110056793
X-GitHub-Login: thunze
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

Non-blocking: I know this is technically outside the scope of this PR, but it would be awesome if you could also migrate this package to `pyproject = true;`, see https://nixos.org/manual/nixpkgs/unstable/#buildpythonpackage-parameters.
