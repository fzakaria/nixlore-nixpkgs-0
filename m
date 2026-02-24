From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backblaze-b2: fix build by relaxing docutils dependency
Date: Tue, 24 Feb 2026 13:28:35 +0000
Message-ID: <493623.rc2847152979@nixpkgs.nixlore.dev>
In-Reply-To: <493623.patch.fc4696c43e73@nixpkgs.nixlore.dev>
References: <493623@nixpkgs.nixlore.dev> <493623.patch.fc4696c43e73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493623#discussion_r2847152979
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/backblaze-b2/package.nix b/pkgs/by-name/ba/backblaze-b2/package.nix
> @@ -46,7 +44,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      setuptools
>    ];
>  
> -  pythonRelaxDeps = [ "phx-class-registry" ];
> +  pythonRelaxDeps = [
> +    "doctutils"

```suggestion
    "docutils"
```
