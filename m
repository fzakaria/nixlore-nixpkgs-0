From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feh: add desktop item to associate feh with images
Date: Thu, 05 Nov 2026 00:06:43 +0000
Message-ID: <583017.rc4474948569@nixpkgs.nixlore.dev>
In-Reply-To: <583017.rc4465092517@nixpkgs.nixlore.dev>
References: <583017@nixpkgs.nixlore.dev> <583017.rc4465092517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583017#discussion_r4474948569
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

It might be worth just [setting it explicitly](
https://github.com/NixOS/nixpkgs/blob/1d060086d60cb76a40cf37109f979d88a5bd6396/nixos/modules/config/xdg/mime.nix#L47-L62); assuming you are not already doing this.
