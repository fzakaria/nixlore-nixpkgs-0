From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: 22.0.0-unstable-2025-08-31 -> 22.0.0-unstable-2025-09-07
Date: Mon, 08 Sep 2025 00:30:36 +0000
Message-ID: <441048.rc2328917762@nixpkgs.nixlore.dev>
In-Reply-To: <441048.patch.e7a609e865e1@nixpkgs.nixlore.dev>
References: <441048@nixpkgs.nixlore.dev> <441048.patch.e7a609e865e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441048#discussion_r2328917762
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
> @@ -33,9 +33,9 @@ let
>      "20.1.8".officialRelease.sha256 = "sha256-ysyB/EYxi2qE9fD5x/F2zI4vjn8UDoo1Z9ukiIrjFGw=";
>      "21.1.0".officialRelease.sha256 = "sha256-4DLEZuhREHMl2t0f1iqvXSRSE5VBMVxd94Tj4m8Yf9s=";
>      "22.0.0-git".gitRelease = {
> -      rev = "0b42e117c829c6e127ef4b1bd82807ba01853128";
> -      rev-version = "22.0.0-unstable-2025-08-31";
> -      sha256 = "sha256-rClCPbTYqw0ZO9dJqJn3bqtuu9yxwcEfJs3vAW2xjAc=";
> +      rev = "6fc32e93066c59a39b3c8c9be4e4f416653a917e";
> +      rev-version = "22.0.0-unstable-2025-09-07";

Compute rev-version

```suggestion
      rev-version = let
        major = "22";
        minor = "0";
        patch = "0";
        baseVersion = "${major}.${minor}.${patch}";
        tag = "unstable";
        year = "2025";
        month = "09";
        day = "07";
        date = "${year}-${month}-${day}";
      in "${baseVersion}-${tag}-${date}";

```
