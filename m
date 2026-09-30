From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lavanda-gtk-theme: reinit at 2024-04-28
Date: Wed, 30 Sep 2026 12:14:33 +0000
Message-ID: <568461.rc4144441366@nixpkgs.nixlore.dev>
In-Reply-To: <568461.patch.c0a05e44b3ad@nixpkgs.nixlore.dev>
References: <568461@nixpkgs.nixlore.dev> <568461.patch.c0a05e44b3ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568461#discussion_r4144441366
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lavanda-gtk-theme/package.nix b/pkgs/by-name/la/lavanda-gtk-theme/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  fetchFromGitHub,
> +  jdupes,
> +  lib,
> +  sassc,
> +  stdenvNoCC,
> +}:
> +
> +stdenvNoCC.mkDerivation rec {

I recognize this was the file as it was deleted, but we shouldn't be re-introducing (near-)toplevel `rec`s. Please switch this to `finalAttrs`.
