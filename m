From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prusa-slicer,super-slicer: migrate to by-name
Date: Sat, 31 Jan 2026 13:00:15 +0000
Message-ID: <485485.rc2749543791@nixpkgs.nixlore.dev>
In-Reply-To: <485485.patch.20ef199331d8@nixpkgs.nixlore.dev>
References: <485485@nixpkgs.nixlore.dev> <485485.patch.20ef199331d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485485#discussion_r2749543791
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11329,15 +11329,6 @@ with pkgs;
>  
>    curaPlugins = recurseIntoAttrs (callPackage ../applications/misc/cura/plugins.nix { });
>  
> -  prusa-slicer = callPackage ../applications/misc/prusa-slicer {
> -    # Build with clang even on Linux, because GCC uses absolutely obscene amounts of memory
> -    # on this particular code base (OOM with 32GB memory and --cores 16 on GCC, succeeds
> -    # with --cores 32 on clang).

Please keep this comment in by-name package
