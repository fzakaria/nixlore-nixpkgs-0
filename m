From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuspell: build man pages in separate derivation
Date: Thu, 28 Aug 2025 17:48:32 +0000
Message-ID: <437567.rc2308135203@nixpkgs.nixlore.dev>
In-Reply-To: <437567.patch.ad1e76f3ab36@nixpkgs.nixlore.dev>
References: <437567@nixpkgs.nixlore.dev> <437567.patch.ad1e76f3ab36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437567#discussion_r2308135203
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nuspell/default.nix b/pkgs/development/libraries/nuspell/default.nix
> @@ -7,7 +7,6 @@
>    pkg-config,
>    icu,
>    catch2_3,
> -  enableManpages ? buildPackages.pandoc.compiler.bootstrapAvailable,
>  }:
>  
>  stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
