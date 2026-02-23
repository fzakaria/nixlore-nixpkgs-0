From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webrtc-audio-processing_1: does not support power
Date: Mon, 23 Feb 2026 15:25:54 +0000
Message-ID: <475123.rc2841479391@nixpkgs.nixlore.dev>
In-Reply-To: <475123.patch.ad79dd563b00@nixpkgs.nixlore.dev>
References: <475123@nixpkgs.nixlore.dev> <475123.patch.ad79dd563b00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475123#discussion_r2841479391
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webrtc-audio-processing_1/package.nix b/pkgs/by-name/we/webrtc-audio-processing_1/package.nix
> @@ -68,17 +68,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>            ++ lib.platforms.loongarch64
>            ++ lib.platforms.mips
> -          ++ lib.platforms.power
>            ++ lib.platforms.riscv
>            ++ lib.platforms.x86
>          );
> -    # BE platforms are unsupported
> +    # BE platforms are unsupported, as is power in general (as per arch.h)

No longer handled here, so this change is unnecessary.

```suggestion
    # BE platforms are unsupported
```
