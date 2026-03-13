From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bgpdump: fix build
Date: Fri, 13 Mar 2026 06:50:50 +0000
Message-ID: <499371.rc2929423421@nixpkgs.nixlore.dev>
In-Reply-To: <499371@nixpkgs.nixlore.dev>
References: <499371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499371#discussion_r2929423421
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bg/bgpdump/package.nix b/pkgs/by-name/bg/bgpdump/package.nix
> @@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
>      description = "Analyze dump files produced by Zebra/Quagga or MRT";
>      license = lib.licenses.hpnd;
>      maintainers = with lib.maintainers; [ lewo ];
> -    platforms = with lib.platforms; linux;
> +    platforms = with lib.platforms; unix;

```suggestion
    platforms = lib.platforms.unix;
```
