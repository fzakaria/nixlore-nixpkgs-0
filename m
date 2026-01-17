From: "JeffDess" <JeffDess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openconnect: add update script
Date: Sat, 17 Jan 2026 04:49:54 +0000
Message-ID: <480375.rc2700637716@nixpkgs.nixlore.dev>
In-Reply-To: <480375@nixpkgs.nixlore.dev>
References: <480375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480375#discussion_r2700637716
X-GitHub-Login: JeffDess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3878,9 +3878,7 @@ with pkgs;
>      SDL_image = SDL_image.override { SDL = SDL_sixel; };
>    };
>  
> -  openconnectPackages = callPackage ../tools/networking/openconnect { };

Removing `openconnect` package from here as it is now auto-included according to [by-name docs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md#name-based-package-directories).
