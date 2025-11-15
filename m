From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] music-assistant: fix `pytestCheckPhase` by pinning to `ffmpeg_7`, 2.6.2 -> 2.6.3
Date: Sat, 15 Nov 2025 15:31:14 +0000
Message-ID: <461660.rc2529958321@nixpkgs.nixlore.dev>
In-Reply-To: <461660.rc2528488736@nixpkgs.nixlore.dev>
References: <461660@nixpkgs.nixlore.dev> <461660.rc2528488736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461660#discussion_r2529958321
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/providers.nix b/pkgs/by-name/mu/music-assistant/providers.nix
> @@ -150,6 +150,6 @@
>          duration-parser
>          yt-dlp
>          ytmusicapi
> -      ];
> +      ]; # missing deno

This is just a convenicene wrapper for people installing yt-dlp from pypi. Nothing we have to do in nixpkgs, because we wrap it into yt-dlp ourselves.
