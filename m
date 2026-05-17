From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wargus: mark Warcess.zip as broken
Date: Sun, 17 May 2026 11:48:44 +0000
Message-ID: <521042.rc3254567351@nixpkgs.nixlore.dev>
In-Reply-To: <521042.rc3254525334@nixpkgs.nixlore.dev>
References: <521042@nixpkgs.nixlore.dev> <521042.rc3254525334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521042#discussion_r3254567351
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wargus/package.nix b/pkgs/by-name/wa/wargus/package.nix
> @@ -27,6 +27,7 @@ let
>    dataDownload = fetchurl {
>      url = "https://archive.org/download/warcraft-ii-tides-of-darkness_202105/Warcess.zip";
>      sha256 = "0yxgvf8xpv1w2bjmny4a38pa3xcdgqckk9abj21ilkc5zqzqmm9b";
> +    meta.broken = true;
>    };

the maintainer @astro tried to do that 4 years ago:
- https://github.com/NixOS/nixpkgs/pull/208180
