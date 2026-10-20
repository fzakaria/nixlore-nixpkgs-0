From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mupdf, python3Packages.pymupdf: update to 1.28.x
Date: Tue, 20 Oct 2026 17:09:45 +0000
Message-ID: <573327.rc4327904484@nixpkgs.nixlore.dev>
In-Reply-To: <573327.rc4324557181@nixpkgs.nixlore.dev>
References: <573327@nixpkgs.nixlore.dev> <573327.rc4324557181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573327#discussion_r4327904484
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mupdf/package.nix b/pkgs/by-name/mu/mupdf/package.nix
> @@ -116,6 +116,7 @@ stdenv.mkDerivation rec {
>      (python3.pythonOnBuildForHost.withPackages (ps: [
>        ps.setuptools
>        ps.clang
> +      ps.pipcl

Good idea. Merged this into the version bump.
