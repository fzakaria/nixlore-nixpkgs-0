From: "MDM23" <MDM23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surrealist: 3.2.4 -> 3.5.3
Date: Mon, 01 Sep 2025 12:02:49 +0000
Message-ID: <432234.rc2313766564@nixpkgs.nixlore.dev>
In-Reply-To: <432234.r3173356371@nixpkgs.nixlore.dev>
References: <432234@nixpkgs.nixlore.dev> <432234.r3173356371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432234#discussion_r2313766564
X-GitHub-Login: MDM23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surrealist/package.nix b/pkgs/by-name/su/surrealist/package.nix
> @@ -79,9 +99,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      nodejs
>      pkg-config
> -    pnpm_9.configHook
> +    bun
> +    typescript
>      rustc
>      rustPlatform.cargoSetupHook
> +    node_modules

```suggestion

```
