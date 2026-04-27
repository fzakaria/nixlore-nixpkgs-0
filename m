From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedpl: init at 2022.11.1
Date: Mon, 27 Apr 2026 16:18:23 +0000
Message-ID: <513438.rc3148722039@nixpkgs.nixlore.dev>
In-Reply-To: <513438.rc3143150642@nixpkgs.nixlore.dev>
References: <513438@nixpkgs.nixlore.dev> <513438.rc3143150642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513438#discussion_r3148722039
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onedpl/package.nix b/pkgs/by-name/on/onedpl/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  lib,
> +  intel-llvm,
> +  fetchFromGitHub,
> +  cmake,
> +  onetbb,
> +  nix-update-script,
> +}:
> +intel-llvm.stdenv.mkDerivation (finalAttrs: {

Opened #514091
