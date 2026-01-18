From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noise-repellent: 0.2.3 -> 0.2.5
Date: Sun, 18 Jan 2026 11:41:25 +0000
Message-ID: <480161.rc2702345419@nixpkgs.nixlore.dev>
In-Reply-To: <480161.patch.29da58509006@nixpkgs.nixlore.dev>
References: <480161@nixpkgs.nixlore.dev> <480161.patch.29da58509006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480161#discussion_r2702345419
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noise-repellent/package.nix b/pkgs/by-name/no/noise-repellent/package.nix
> @@ -10,15 +10,15 @@
>    lv2,
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {

I personally prefer to make such changes in separate commits, but since there aren't any other errors in this PR, it doesn't worth the next review round..
