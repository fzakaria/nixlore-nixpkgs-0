From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.clean-fid: migrate to pyproject
Date: Sun, 14 Jun 2026 22:46:40 +0000
Message-ID: <529051.rc3410382112@nixpkgs.nixlore.dev>
In-Reply-To: <529051.patch.71f1c075231c@nixpkgs.nixlore.dev>
References: <529051@nixpkgs.nixlore.dev> <529051.patch.71f1c075231c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529051#discussion_r3410382112
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clean-fid/default.nix b/pkgs/development/python-modules/clean-fid/default.nix
> @@ -42,7 +47,7 @@ buildPythonPackage {
>  
>    meta = {
>      description = "PyTorch - FID calculation with proper image resizing and quantization steps [CVPR 2022]";

```suggestion
    description = "PyTorch - FID calculation with proper image resizing and quantization steps [CVPR 2022]";
    downloagPage = "https://github.com/GaParmar/clean-fid";
```
