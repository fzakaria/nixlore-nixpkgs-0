From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feh: add desktop item to associate feh with images
Date: Wed, 04 Nov 2026 08:01:40 +0000
Message-ID: <583017.rc4465092517@nixpkgs.nixlore.dev>
In-Reply-To: <583017.patch.2daaf1d59d7b@nixpkgs.nixlore.dev>
References: <583017@nixpkgs.nixlore.dev> <583017.patch.2daaf1d59d7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583017#discussion_r4465092517
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feh/package.nix b/pkgs/by-name/fe/feh/package.nix
> @@ -54,6 +55,32 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optional stdenv.hostPlatform.isDarwin "verscmp=0"
>    ++ lib.optional enableAutoreload "inotify=1";
>  
> +  desktopItems = [

`feh` [bundles its own](https://codeberg.org/derf/feh/src/branch/master/share/applications) desktop file that should/could be made as part of the build process.

That said, I am not opposed to including one in the way that you have.

It might be worth taking some inspiration from the upstream one for things like the categories.
