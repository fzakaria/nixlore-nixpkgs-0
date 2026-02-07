From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rollo-printer: init at 1.8.4
Date: Sat, 07 Feb 2026 17:13:15 +0000
Message-ID: <464258.rc2777803373@nixpkgs.nixlore.dev>
In-Reply-To: <464258.patch.6f33da558e15@nixpkgs.nixlore.dev>
References: <464258@nixpkgs.nixlore.dev> <464258.patch.6f33da558e15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464258#discussion_r2777803373
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rollo-printer/package.nix b/pkgs/by-name/ro/rollo-printer/package.nix
> @@ -0,0 +1,32 @@
> +{
> +  cups,
> +  fetchurl,
> +  lib,
> +  stdenv,
> +}: stdenv.mkDerivation (finalAttrs: {

`nixfmt` wants a line break here (before `stdenv.mkDerivation`).  That why CI checks currently fail.
