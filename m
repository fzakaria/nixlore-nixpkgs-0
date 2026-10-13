From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtags: add riscv64-linux support
Date: Tue, 13 Oct 2026 00:07:43 +0000
Message-ID: <573352.rc4253430923@nixpkgs.nixlore.dev>
In-Reply-To: <573352.patch.cd4c68cdaa03@nixpkgs.nixlore.dev>
References: <573352@nixpkgs.nixlore.dev> <573352.patch.cd4c68cdaa03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573352#discussion_r4253430923
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtags/package.nix b/pkgs/by-name/rt/rtags/package.nix
> @@ -55,6 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
>      description = "C/C++ client-server indexer based on clang";
>      homepage = "https://github.com/andersbakken/rtags";
>      license = lib.licenses.gpl3Plus;
> -    platforms = with lib.platforms; x86_64 ++ aarch64;
> +    platforms = with lib.platforms; x86_64 ++ aarch64 ++ riscv64;

```suggestion
    platforms = with lib.platforms; x86_64 ++ aarch64 ++ loongarch64 ++ riscv64;
```
