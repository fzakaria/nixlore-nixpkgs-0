From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shadps4: 0.15.0 -> 0.16.0
Date: Sun, 07 Jun 2026 16:30:33 +0000
Message-ID: <527091.rc3369700666@nixpkgs.nixlore.dev>
In-Reply-To: <527091.patch.ced209c57f54@nixpkgs.nixlore.dev>
References: <527091@nixpkgs.nixlore.dev> <527091.patch.ced209c57f54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527091#discussion_r3369700666
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minimp3/package.nix b/pkgs/by-name/mi/minimp3/package.nix
> @@ -0,0 +1,41 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "minimp3";
> +  version = "0-unstable-2026-03-12";

incredibly odd how all other package repos package 5 year old version https://repology.org/project/minimp3/versions
