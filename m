From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microcad: add riscv64-linux support
Date: Tue, 13 Oct 2026 00:36:47 +0000
Message-ID: <573407.rc4253580001@nixpkgs.nixlore.dev>
In-Reply-To: <573407.patch.5b54fb23e240@nixpkgs.nixlore.dev>
References: <573407@nixpkgs.nixlore.dev> <573407.patch.5b54fb23e240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573407#discussion_r4253580001
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microcad/package.nix b/pkgs/by-name/mi/microcad/package.nix
> @@ -43,6 +43,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      platforms = [
>        "x86_64-linux"
>        "aarch64-linux"
> +      "riscv64-linux"
>      ]
>      ++ lib.platforms.darwin;

```suggestion
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
```
