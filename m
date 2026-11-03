From: "kintrix007" <kintrix007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libtorrent-rasterbar: 2_0_x -> 2_1_x
Date: Tue, 03 Nov 2026 16:56:18 +0000
Message-ID: <560248.rc4457854192@nixpkgs.nixlore.dev>
In-Reply-To: <560248.patch.4cc8d6ff0c7a@nixpkgs.nixlore.dev>
References: <560248@nixpkgs.nixlore.dev> <560248.patch.4cc8d6ff0c7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560248#discussion_r4457854192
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

I see you are updating the `libtorrent-rasterbar` to point to a 2.1.x version instead of a 2.0.x version. Why update other packages that were using `libtorrent-rasterbar` to specifically use a 2.0.x version? I would expect them to work with both?
