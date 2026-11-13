From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] treewide: fix licenses
Date: Fri, 13 Nov 2026 16:43:37 +0000
Message-ID: <587622.rc4566051619@nixpkgs.nixlore.dev>
In-Reply-To: <587622.patch.0cbec959a3cb@nixpkgs.nixlore.dev>
References: <587622@nixpkgs.nixlore.dev> <587622.patch.0cbec959a3cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587622#discussion_r4566051619
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apio/package.nix b/pkgs/by-name/ap/apio/package.nix
> @@ -79,7 +79,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      description = "Open source ecosystem for open FPGA boards";
>      mainProgram = "apio";
>      homepage = "https://github.com/FPGAwars/apio";
> -    license = lib.licenses.gpl2Only;
> +    license = lib.licenses.gpl3Only;

```suggestion
    license = lib.licenses.gpl3Plus;
```
[Source](https://github.com/FPGAwars/apio/blob/fa02828f75a614679455bd5fea8133e8dff26ba7/pyproject.toml#L22)
