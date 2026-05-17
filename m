From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wargus: mark Warcess.zip as broken
Date: Sun, 17 May 2026 11:15:32 +0000
Message-ID: <521042.rc3254525334@nixpkgs.nixlore.dev>
In-Reply-To: <521042.patch.ebb780929ebf@nixpkgs.nixlore.dev>
References: <521042@nixpkgs.nixlore.dev> <521042.patch.ebb780929ebf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521042#discussion_r3254525334
X-GitHub-Login: wegank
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

Perhaps this could be converted to `requireFile`?
