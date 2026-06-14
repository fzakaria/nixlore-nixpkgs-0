From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shantell-sans: init at 1.011
Date: Sun, 14 Jun 2026 11:48:50 +0000
Message-ID: <526443.rc3409482072@nixpkgs.nixlore.dev>
In-Reply-To: <526443.patch.245d220928cc@nixpkgs.nixlore.dev>
References: <526443@nixpkgs.nixlore.dev> <526443.patch.245d220928cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526443#discussion_r3409482072
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shantell-sans/package.nix b/pkgs/by-name/sh/shantell-sans/package.nix
> @@ -0,0 +1,47 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchzip,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {

```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
```
