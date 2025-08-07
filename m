From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotdl: 4.2.11 -> 4.4.1
Date: Thu, 07 Aug 2025 06:13:46 +0000
Message-ID: <431653.rc2259192670@nixpkgs.nixlore.dev>
In-Reply-To: <431653.patch.06d2b30b66d3@nixpkgs.nixlore.dev>
References: <431653@nixpkgs.nixlore.dev> <431653.patch.06d2b30b66d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431653#discussion_r2259192670
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotdl/package.nix b/pkgs/by-name/sp/spotdl/package.nix
> @@ -42,6 +42,7 @@ python3.pkgs.buildPythonApplication rec {
>        websockets
>        yt-dlp
>        ytmusicapi
> +      hatchling

Hatchling must go to `build-system` instead of Poetry: https://github.com/spotDL/spotify-downloader/blob/789b7649d036666d8e2e07913e97a1de7a340f8b/pyproject.toml#L97-L99
