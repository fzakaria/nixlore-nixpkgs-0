From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotdl: 4.2.11 -> 4.4.1
Date: Thu, 07 Aug 2025 06:37:25 +0000
Message-ID: <431653.rc2259234088@nixpkgs.nixlore.dev>
In-Reply-To: <431653.rc2259192670@nixpkgs.nixlore.dev>
References: <431653@nixpkgs.nixlore.dev> <431653.rc2259192670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431653#discussion_r2259234088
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

yup, that's their bad. i just commented on the Nix code
