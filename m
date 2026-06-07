From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-viewer: 3.32 -> 3.34
Date: Sun, 07 Jun 2026 21:16:57 +0000
Message-ID: <528902.rc3370098744@nixpkgs.nixlore.dev>
In-Reply-To: <528902.patch.53a584af2add@nixpkgs.nixlore.dev>
References: <528902@nixpkgs.nixlore.dev> <528902.patch.53a584af2add@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528902#discussion_r3370098744
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpu-viewer/package.nix b/pkgs/by-name/gp/gpu-viewer/package.nix
> @@ -29,14 +29,15 @@
> [...]
> +  __structuredAttrs = true;
>  
>    src = fetchFromGitHub {
>      owner = "arunsivaramanneo";
>      repo = "gpu-viewer";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-gtYdWNceeB4gKS7s14rM/yt0xeaFA+DVrHR/DDkJouU=";
> +    hash = "sha256-ovgP5RaFAT01zccQiyy1vERBj9OW77v0hMZ0SjoS74M=";

```
100 10.23M   0 10.23M   0      0  6.26M      0           00:01          8.94M
unpacking source archive /nix/var/nix/builds/nix-99561-2815935265/download.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/mah81d78rmdiygk8522lwbz42fiz93x3-source.drv':
         specified: sha256-ovgP5RaFAT01zccQiyy1vERBj9OW77v0hMZ0SjoS74M=
            got:    sha256-q6K8O60FkSbY1J+qI/V4UiRmu2x2sPP4ht64CNzlXIU=
```
