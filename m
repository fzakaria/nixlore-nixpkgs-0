From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xcaplib: 2.0.1-unstable-2025-03-20 -> 2.0.2
Date: Wed, 28 Jan 2026 07:21:15 +0000
Message-ID: <483164.rc2735194946@nixpkgs.nixlore.dev>
In-Reply-To: <483164.patch.c80822298fcd@nixpkgs.nixlore.dev>
References: <483164@nixpkgs.nixlore.dev> <483164.patch.c80822298fcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483164#discussion_r2735194946
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xcaplib/default.nix b/pkgs/development/python-modules/xcaplib/default.nix
> @@ -37,7 +36,7 @@ buildPythonPackage {
>  
>    pythonImportsCheck = [ "xcaplib" ];
>  
> -  passthru.updateScript = unstableGitUpdater { };
> +  passthru.updateScript = nix-update-script { };

We can remove this entirely since it's [implicitly passed to python modules](https://github.com/NixOS/nixpkgs/blob/aa130ba8926861ca83f4127cd0ac88e6edcdccbc/pkgs/development/interpreters/python/mk-python-derivation.nix#L420).


```suggestion
```
