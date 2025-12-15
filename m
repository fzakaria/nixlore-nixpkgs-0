From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-image-reaction: init at 1.3
Date: Mon, 15 Dec 2025 16:47:08 +0000
Message-ID: <471024.rc2620136109@nixpkgs.nixlore.dev>
In-Reply-To: <471024.patch.1c90e132ed86@nixpkgs.nixlore.dev>
References: <471024@nixpkgs.nixlore.dev> <471024.patch.1c90e132ed86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471024#discussion_r2620136109
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-image-reaction/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-image-reaction/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  stdenv,
> +  cmake,
> +  obs-studio,
> +}:
> +
> +stdenv.mkDerivation rec {

Why a recursive attrset and not `mkDerivation (finalAttrs: {...})`? It should be more idiomatic and suggested.
