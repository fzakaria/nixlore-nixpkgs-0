From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multimidicast: init at 1.4
Date: Sun, 10 Aug 2025 16:10:09 +0000
Message-ID: <432556.rc2265346093@nixpkgs.nixlore.dev>
In-Reply-To: <432556.patch.f440d9988c05@nixpkgs.nixlore.dev>
References: <432556@nixpkgs.nixlore.dev> <432556.patch.f440d9988c05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432556#discussion_r2265346093
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multimidicast/package.nix b/pkgs/by-name/mu/multimidicast/package.nix
> @@ -0,0 +1,29 @@
> +{ lib, stdenv, fetchurl, alsa-lib }:
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
a bit more preferred than rec (override improvements + some recursion shenanigans)
