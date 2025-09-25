From: "nyxar77" <nyxar77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update package.nix
Date: Thu, 25 Sep 2025 05:37:08 +0000
Message-ID: <445939.rc2377789510@nixpkgs.nixlore.dev>
In-Reply-To: <445939.rc2377763111@nixpkgs.nixlore.dev>
References: <445939@nixpkgs.nixlore.dev> <445939.rc2377763111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445939#discussion_r2377789510
X-GitHub-Login: nyxar77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/base16-schemes/package.nix b/pkgs/by-name/ba/base16-schemes/package.nix
> @@ -5,13 +5,13 @@
>  }:
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "base16-schemes";
> -  version = "0-unstable-2025-06-04";
> +  version = "unstable-2025-9-25";

is there a reason why the build failed for `x86_64-linux` and other architecture?
