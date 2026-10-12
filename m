From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netboot: add riscv64-linux support
Date: Mon, 12 Oct 2026 23:55:50 +0000
Message-ID: <573391.rc4253372369@nixpkgs.nixlore.dev>
In-Reply-To: <573391.patch.55af0b269367@nixpkgs.nixlore.dev>
References: <573391@nixpkgs.nixlore.dev> <573391.patch.55af0b269367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573391#discussion_r4253372369
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netboot/package.nix b/pkgs/by-name/ne/netboot/package.nix
> @@ -43,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
>      platforms = [
>        "x86_64-linux"
>        "aarch64-linux"
> +      "riscv64-linux"
>      ];

```suggestion
    platforms = lib.platforms.linux;
```

It even builds on loongarch64-linux, so it probably supports more platforms than that?
