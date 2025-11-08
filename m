From: "4JX" <4JX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ckb-next: 0.6.2 -> 0.6.2-unstable-2025-09-25; Switch to Qt6
Date: Sat, 08 Nov 2025 18:43:00 +0000
Message-ID: <446679.rc2507066401@nixpkgs.nixlore.dev>
In-Reply-To: <446679.rc2507060504@nixpkgs.nixlore.dev>
References: <446679@nixpkgs.nixlore.dev> <446679.rc2507060504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446679#discussion_r2507066401
X-GitHub-Login: 4JX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ck/ckb-next/package.nix b/pkgs/by-name/ck/ckb-next/package.nix
> @@ -1,51 +1,48 @@
> [...]
>    udevCheckHook,
> +  wayland-protocols,
>  }:
>  
> -stdenv.mkDerivation rec {
> -  version = "0.6.2";
> +stdenv.mkDerivation {
> +  version = "0.6.2-source-2025-09-25";

Whoops, fixed
