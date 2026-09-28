From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luajit_openresty: add riscv64 support
Date: Mon, 28 Sep 2026 21:46:36 +0000
Message-ID: <567986.rc4127324925@nixpkgs.nixlore.dev>
In-Reply-To: <567986.patch.ea8f81c9f422@nixpkgs.nixlore.dev>
References: <567986@nixpkgs.nixlore.dev> <567986.patch.ea8f81c9f422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567986#discussion_r4127324925
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/luajit/openresty.nix b/pkgs/development/interpreters/luajit/openresty.nix
> @@ -2,23 +2,42 @@
> [...]
> +  stdenv,
>    passthruFun,
>  }:
>  
> -callPackage ./default.nix rec {
> -  version = "2.1-20260724";
> +let
> +  version = "2.1-20260824";

suggestion: perhaps the bump should go in a separate commit?
