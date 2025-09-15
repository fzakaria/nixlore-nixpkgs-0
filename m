From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncbi-amrfinderplus: init at 4.0.23
Date: Mon, 15 Sep 2025 03:09:27 +0000
Message-ID: <440970.rc2347790205@nixpkgs.nixlore.dev>
In-Reply-To: <440970.patch.5c157ef08270@nixpkgs.nixlore.dev>
References: <440970@nixpkgs.nixlore.dev> <440970.patch.5c157ef08270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440970#discussion_r2347790205
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nc/ncbi-amrfinderplus/package.nix b/pkgs/by-name/nc/ncbi-amrfinderplus/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  hmmer,
> +  lib,
> +  makeWrapper,
> +  stdenv,
> +  versionCheckHook,
> +}:
> +
> +stdenv.mkDerivation rec {

This should use the `finalAttrs` pattern instead of `rec`.
