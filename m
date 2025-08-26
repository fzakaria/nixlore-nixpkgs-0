From: "freerig" <freerig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotdl: 4.2.11 -> 4.4.1
Date: Tue, 26 Aug 2025 22:58:06 +0000
Message-ID: <431653.rc2302327909@nixpkgs.nixlore.dev>
In-Reply-To: <431653.rc2259192670@nixpkgs.nixlore.dev>
References: <431653@nixpkgs.nixlore.dev> <431653.rc2259192670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431653#discussion_r2302327909
X-GitHub-Login: freerig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotdl/package.nix b/pkgs/by-name/sp/spotdl/package.nix
> @@ -42,6 +42,7 @@ python3.pkgs.buildPythonApplication rec {
>        websockets
>        yt-dlp
>        ytmusicapi
> +      hatchling

btw you can remove poetry-core now, as the project doesn't use it anymore
