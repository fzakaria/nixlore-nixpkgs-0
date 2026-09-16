From: "tbaldwin-dev" <tbaldwin-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: 12.1.2 -> 12.1.4
Date: Wed, 16 Sep 2026 04:12:22 +0000
Message-ID: <563623.rc4022420976@nixpkgs.nixlore.dev>
In-Reply-To: <563623.patch.6641e07562b9@nixpkgs.nixlore.dev>
References: <563623@nixpkgs.nixlore.dev> <563623.patch.6641e07562b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563623#discussion_r4022420976
X-GitHub-Login: tbaldwin-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/default.nix b/pkgs/tools/security/ghidra/default.nix
> @@ -28,11 +28,11 @@ let
>  in
>  stdenv.mkDerivation rec {
>    pname = "ghidra";
> -  version = "12.1.2";
> +  version = "12.1.3";
>    versiondate = "20260605";

This needs to be updated to `20260817`
