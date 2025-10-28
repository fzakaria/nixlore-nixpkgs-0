From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.36.04 -> 6.38.00
Date: Tue, 28 Oct 2025 00:06:57 +0000
Message-ID: <454678.rc2467494309@nixpkgs.nixlore.dev>
In-Reply-To: <454678.patch.b6ace79de1bd@nixpkgs.nixlore.dev>
References: <454678@nixpkgs.nixlore.dev> <454678.patch.b6ace79de1bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454678#discussion_r2467494309
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/root/package.nix b/pkgs/by-name/ro/root/package.nix
> @@ -246,8 +187,6 @@ stdenv.mkDerivation rec {
>    # Before that, please make sure if root.debug exists before using it.
>    separateDebugInfo = true;
>  
> -  setupHook = ./setup-hook.sh;

This is not a way to go about this. ROOT_INCLUDE_PATH is still useful, it's not for the root itself, it sets it for other packages.
