From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.weasel: fix dependency conflict caused by typer-slim
Date: Sat, 29 Nov 2025 19:31:44 +0000
Message-ID: <466257.rc2573154706@nixpkgs.nixlore.dev>
In-Reply-To: <466257.patch.6090e0cca462@nixpkgs.nixlore.dev>
References: <466257@nixpkgs.nixlore.dev> <466257.patch.6090e0cca462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466257#discussion_r2573154706
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/weasel/default.nix b/pkgs/development/python-modules/weasel/default.nix
> @@ -35,6 +35,11 @@ buildPythonPackage rec {
>  
>    build-system = [ setuptools ];
>  
> +  postPatch = ''

Thanks for the fix!
```suggestion

  # TODO
  postPatch = ''
```
Please add a comment explaining the reason for this patch.
Add a link to https://github.com/NixOS/nixpkgs/issues/464762 so that people can check where this comes from.
