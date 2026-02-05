From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_opencascade-occt:_7.8.1=E2=86=92_7.9.3?=
Date: Thu, 05 Feb 2026 20:26:42 +0000
Message-ID: <486359.rc2771006903@nixpkgs.nixlore.dev>
In-Reply-To: <486359.patch.32c29900453c@nixpkgs.nixlore.dev>
References: <486359@nixpkgs.nixlore.dev> <486359.patch.32c29900453c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486359#discussion_r2771006903
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythonocc-core/default.nix b/pkgs/development/python-modules/pythonocc-core/default.nix
> @@ -17,16 +17,15 @@
> [...]
>    swig,
>  }:
> -
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "pythonocc-core";
> -  version = "7.8.1.1";
> +  version = "7.9.0-unstable-2025-12-31";

Add a comment above this line explaining why we are packaging a newer commit. Also indicate when we should go back to the regular releases (e.g. next version).
