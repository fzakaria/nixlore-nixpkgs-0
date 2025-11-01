From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleepwatcher: init at 2.2.1
Date: Sat, 01 Nov 2025 20:23:37 +0000
Message-ID: <455927.rc2483900791@nixpkgs.nixlore.dev>
In-Reply-To: <455927.r3407700316@nixpkgs.nixlore.dev>
References: <455927@nixpkgs.nixlore.dev> <455927.r3407700316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455927#discussion_r2483900791
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/sleepwatcher/default.nix b/pkgs/os-specific/darwin/sleepwatcher/default.nix
> @@ -0,0 +1,50 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchurl,
> +}:
> +
> +stdenv.mkDerivation rec {

The recommendation (no pun intended) is to use `finalAttrs` over `rec` so that overriding works properly.
