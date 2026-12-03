From: "joaosreis" <joaosreis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmod: enable signature inspection
Date: Thu, 03 Dec 2026 13:36:24 +0000
Message-ID: <592642.rc4785473026@nixpkgs.nixlore.dev>
In-Reply-To: <592642.patch.4152e1cb3601@nixpkgs.nixlore.dev>
References: <592642@nixpkgs.nixlore.dev> <592642.patch.4152e1cb3601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592642#discussion_r4785473026
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kmod/default.nix b/pkgs/os-specific/linux/kmod/default.nix
> @@ -58,13 +59,14 @@ stdenv.mkDerivation (finalAttrs: {
>      xz
>      zstd
>      zlib
> +    openssl

```suggestion
  ]
  ++ lib.optionals withOpenssl [
    openssl
```
