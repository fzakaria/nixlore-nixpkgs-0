From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-patchelf: Fix ignore-missing for dlopen with multiple sonames
Date: Mon, 02 Feb 2026 11:49:40 +0000
Message-ID: <485011.rc2753957533@nixpkgs.nixlore.dev>
In-Reply-To: <485011.patch.9a56f3adf125@nixpkgs.nixlore.dev>
References: <485011@nixpkgs.nixlore.dev> <485011.patch.9a56f3adf125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485011#discussion_r2753957533
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-patchelf/package.nix b/pkgs/by-name/au/auto-patchelf/package.nix
> @@ -11,7 +11,7 @@ in
>  # Note: Not using python3Packages.buildPythonApplication because of dependency propagation.
>  stdenv.mkDerivation {
>    pname = "auto-patchelf";
> -  version = "0-unstable-2024-08-14";
> +  version = "0-unstable-2026-01-29";

Actually a good idea :-)
