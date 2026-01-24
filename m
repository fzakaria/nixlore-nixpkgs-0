From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xcaplib: 2.0.1-unstable-2025-03-20 -> 2.0.2
Date: Sat, 24 Jan 2026 02:37:04 +0000
Message-ID: <483164.rc2723456890@nixpkgs.nixlore.dev>
In-Reply-To: <483164.patch.c80822298fcd@nixpkgs.nixlore.dev>
References: <483164@nixpkgs.nixlore.dev> <483164.patch.c80822298fcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483164#discussion_r2723456890
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xcaplib/default.nix b/pkgs/development/python-modules/xcaplib/default.nix
> @@ -6,20 +6,20 @@
> [...]
> -  unstableGitUpdater,
> +  nix-update-script,
>  }:
>  
> -buildPythonPackage {
> +buildPythonPackage (finalAttrs: {
>    pname = "xcaplib";
>    # latest commit is needed for python 3.13 compat.

This comment can be removed now.
