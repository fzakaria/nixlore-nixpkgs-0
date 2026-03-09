From: "Fl-ris" <Fl-ris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kirimoto: init at 4.6.3
Date: Mon, 09 Mar 2026 19:31:09 +0000
Message-ID: <494042.rc2907506474@nixpkgs.nixlore.dev>
In-Reply-To: <494042.rc2906974743@nixpkgs.nixlore.dev>
References: <494042@nixpkgs.nixlore.dev> <494042.rc2906974743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494042#discussion_r2907506474
X-GitHub-Login: Fl-ris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kirimoto/package.nix b/pkgs/by-name/ki/kirimoto/package.nix
> @@ -0,0 +1,42 @@
> +{
> +  lib,
> +  appimageTools,
> +  fetchurl,
> +}:
> +
> +let
> +  version = "4.6.3";

Thank you for your review. I don't think using finalAttrs would make sense here since I'm not using stdenv.mkDerivation like in your PR, this package is not build from source but extracted from an Appimage. I define pname, version, and src in the let block to use later with both extractType2 and wrapType2.
