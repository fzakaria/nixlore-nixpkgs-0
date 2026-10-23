From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libpng12: drop
Date: Fri, 23 Oct 2026 17:12:18 +0000
Message-ID: <577920.rc4362249956@nixpkgs.nixlore.dev>
In-Reply-To: <577920.patch.db8a46eec9ff@nixpkgs.nixlore.dev>
References: <577920@nixpkgs.nixlore.dev> <577920.patch.db8a46eec9ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577920#discussion_r4362249956
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
> @@ -209,7 +209,6 @@ rec {
>          flac
>          libglut
>          libjpeg
> -        libpng12

Are we sure this is okay?
I found this in the linked repository:
https://github.com/AppImageCommunity/pkg2appimage/issues/410

I also stumbled onto this when I saw that appimage has libgcrypt as a dependency and I am still not sure if it can be removed without issues
