From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add flint lang packages
Date: Tue, 16 Jun 2026 18:44:48 +0000
Message-ID: <530494.rc3423189911@nixpkgs.nixlore.dev>
In-Reply-To: <530494.patch.70918cd6a9f4@nixpkgs.nixlore.dev>
References: <530494@nixpkgs.nixlore.dev> <530494.patch.70918cd6a9f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530494#discussion_r3423189911
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flintc/package.nix b/pkgs/by-name/fl/flintc/package.nix
> @@ -0,0 +1,48 @@
> +{
> +  stdenv,
> +  fetchurl,
> +  autoPatchelfHook,
> +  lib,
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
Using `finalAttrs` is preferred over `rec` because it makes overrides easier to deal with.
