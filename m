From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdlv: Bunch of clean ups
Date: Wed, 02 Sep 2026 17:35:53 +0000
Message-ID: <486619.rc3916908198@nixpkgs.nixlore.dev>
In-Reply-To: <486619.patch.fb573dc3d001@nixpkgs.nixlore.dev>
References: <486619@nixpkgs.nixlore.dev> <486619.patch.fb573dc3d001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486619#discussion_r3916908198
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdlv/package.nix b/pkgs/by-name/gd/gdlv/package.nix
> @@ -2,26 +2,31 @@
>    lib,
>    buildGoModule,
>    fetchFromGitHub,
> +  nix-update-script,
>  }:
> -buildGoModule rec {
> +buildGoModule (finalAttrs: {

Please resolve the conflicts.
This change seems to be already merged into master branch via another commit https://github.com/NixOS/nixpkgs/commit/9380e05c3c67f650676c36bbfb7581c52671878b.
