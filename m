From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyluwen: fix segfault
Date: Fri, 09 Oct 2026 08:14:10 +0000
Message-ID: <570954.rc4228063423@nixpkgs.nixlore.dev>
In-Reply-To: <570954.patch.c14861fecc61@nixpkgs.nixlore.dev>
References: <570954@nixpkgs.nixlore.dev> <570954.patch.c14861fecc61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570954#discussion_r4228063423
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyluwen/default.nix b/pkgs/development/python-modules/pyluwen/default.nix
> @@ -38,6 +38,13 @@ buildPythonPackage (finalAttrs: {
>      sed -i '0,/version = /{s/version = "*.*.*"/version = "${finalAttrs.version}"/g}' Cargo.toml
>    '';
>  
> +  maturinBuildFlags = [

Please add a comment explaining the rationale.
