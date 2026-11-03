From: "kintrix007" <kintrix007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libtorrent-rasterbar: 2_0_x -> 2_1_x
Date: Tue, 03 Nov 2026 16:50:22 +0000
Message-ID: <560248.rc4457784170@nixpkgs.nixlore.dev>
In-Reply-To: <560248.patch.86461e2304c3@nixpkgs.nixlore.dev>
References: <560248@nixpkgs.nixlore.dev> <560248.patch.86461e2304c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560248#discussion_r4457784170
X-GitHub-Login: kintrix007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vl/vlc-bittorrent/package.nix b/pkgs/by-name/vl/vlc-bittorrent/package.nix
> @@ -4,7 +4,7 @@
>    autoreconfHook,
>    boost,
>    fetchFromGitHub,
> -  libtorrent-rasterbar,
> +  libtorrent-rasterbar-2_0_x,

Why is this change necessary? Both `libtorrent-rasterbar` and `libtorrent-rasterbar-2_0_x` point to the same package version.

Currently  `2.0.12` on `nixos-26.05` and `2.0.13` on `nixos-unstable`. After this update, do none of these packages build with 2.1.x? 

Why do we want to have `libtorrent-rasterbar-2_0_x`?
