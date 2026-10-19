From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] audiobookshelf: clean up and modernization
Date: Mon, 19 Oct 2026 00:55:24 +0000
Message-ID: <575784.rc4309517018@nixpkgs.nixlore.dev>
In-Reply-To: <575784.patch.bdaace8c1cf5@nixpkgs.nixlore.dev>
References: <575784@nixpkgs.nixlore.dev> <575784.patch.bdaace8c1cf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575784#discussion_r4309517018
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audiobookshelf/client.nix b/pkgs/by-name/au/audiobookshelf/client.nix
> @@ -1,23 +1,29 @@
> [...]
>  
>    buildNpmPackage,
>    nodejs,
>  }:
>  buildNpmPackage {
> -  pname = "audiobookshelf-client";
> -  inherit version nodejs;
> +  pname = "${pname}-client";

I think we should stay explicit in this pname. If ABS changes its pname that’s enough work that this would be caught.
