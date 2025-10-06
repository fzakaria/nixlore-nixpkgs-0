From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcec_platform: add cmake 4 support
Date: Mon, 06 Oct 2025 12:29:01 +0000
Message-ID: <449090.rc2406016918@nixpkgs.nixlore.dev>
In-Reply-To: <449090.patch.81a06528427e@nixpkgs.nixlore.dev>
References: <449090@nixpkgs.nixlore.dev> <449090.patch.81a06528427e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449090#discussion_r2406016918
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcec/platform.nix b/pkgs/development/libraries/libcec/platform.nix
> @@ -5,15 +5,15 @@
>    cmake,
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation {
>    pname = "p8-platform";
>    version = "2.1.0.1";

This must be updated with the unstable pattern
