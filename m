From: "kintrix007" <kintrix007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libtorrent-rasterbar: 2_0_x -> 2_1_x
Date: Tue, 03 Nov 2026 17:03:17 +0000
Message-ID: <560248.rc4457933070@nixpkgs.nixlore.dev>
In-Reply-To: <560248.rc4457854192@nixpkgs.nixlore.dev>
References: <560248@nixpkgs.nixlore.dev> <560248.rc4457854192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560248#discussion_r4457933070
X-GitHub-Login: kintrix007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5835,7 +5834,7 @@ with pkgs;
>      libprom
>      ;
>  
> -  libtorrent-rasterbar = libtorrent-rasterbar-2_0_x;
> +  libtorrent-rasterbar = libtorrent-rasterbar-2_1_x;

If I cannot make it work with the latest `libtorrent-rasterbar` then I will check if it's an issue upstream create an issue accordingly. If it's simple enough, then I might patch it too.
