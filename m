From: "Loomeh" <Loomeh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libresplit: 0-unstable-2025-10-15 -> 0-unstable-2025-11-11
Date: Fri, 14 Nov 2025 11:03:40 +0000
Message-ID: <454352.rc2527094601@nixpkgs.nixlore.dev>
In-Reply-To: <454352.rc2524988069@nixpkgs.nixlore.dev>
References: <454352@nixpkgs.nixlore.dev> <454352.rc2524988069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454352#discussion_r2527094601
X-GitHub-Login: Loomeh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libresplit/package.nix b/pkgs/by-name/li/libresplit/package.nix
> @@ -1,31 +1,33 @@
> [...]
>    pkg-config,
>    unstableGitUpdater,
>    wrapGAppsHook3,
> -  xxd,
>  }:
>  
> -stdenv.mkDerivation {
> +gcc15Stdenv.mkDerivation {

We use gcc15 because it provides the #embed directive which allows us to build without xxd.
