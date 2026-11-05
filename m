From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feh: add desktop item to associate feh with images
Date: Thu, 05 Nov 2026 23:37:42 +0000
Message-ID: <583017.rc4487343180@nixpkgs.nixlore.dev>
In-Reply-To: <583017.rc4465092517@nixpkgs.nixlore.dev>
References: <583017@nixpkgs.nixlore.dev> <583017.rc4465092517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583017#discussion_r4487343180
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feh/package.nix b/pkgs/by-name/fe/feh/package.nix
> @@ -54,6 +55,32 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optional stdenv.hostPlatform.isDarwin "verscmp=0"
>    ++ lib.optional enableAutoreload "inotify=1";
>  
> +  desktopItems = [

oh cool thanks for finding this. This is really helpful
