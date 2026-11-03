From: "Boosted-Bonobo" <Boosted-Bonobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libtorrent-rasterbar: 2_0_x -> 2_1_x
Date: Tue, 03 Nov 2026 16:59:41 +0000
Message-ID: <560248.rc4457892884@nixpkgs.nixlore.dev>
In-Reply-To: <560248.rc4457784170@nixpkgs.nixlore.dev>
References: <560248@nixpkgs.nixlore.dev> <560248.rc4457784170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560248#discussion_r4457892884
X-GitHub-Login: Boosted-Bonobo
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

It seems only qbittorrent has had any commits addressing the new version which can be cherry-picked to build with the new libtorrent, which is why we still want to keep 2.0 around.

Last deluge release was almost 2 years ago, and I believe it will be the last of the bunch that will transition.

Never heard about the others tho.
