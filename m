From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libinput: 1.29.2 -> 1.31.1
Date: Mon, 23 Feb 2026 23:18:46 +0000
Message-ID: <493438.rc2843571729@nixpkgs.nixlore.dev>
In-Reply-To: <493438.patch.6e0d2bd48218@nixpkgs.nixlore.dev>
References: <493438@nixpkgs.nixlore.dev> <493438.patch.6e0d2bd48218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493438#discussion_r2843571729
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libinput/default.nix b/pkgs/development/libraries/libinput/default.nix
> @@ -85,6 +82,7 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [
>      libevdev
> +    lua5_4_compat

Any specific reason to use this over `lua5_4`?
