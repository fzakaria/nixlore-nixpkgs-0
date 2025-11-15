From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] music-assistant: fix `pytestCheckPhase` by pinning to `ffmpeg_7`, 2.6.2 -> 2.6.3
Date: Sat, 15 Nov 2025 00:04:45 +0000
Message-ID: <461660.rc2529293917@nixpkgs.nixlore.dev>
In-Reply-To: <461660.rc2528488736@nixpkgs.nixlore.dev>
References: <461660@nixpkgs.nixlore.dev> <461660.rc2528488736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461660#discussion_r2529293917
X-GitHub-Login: SuperSandro2000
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

Isn't this https://pypi.org/project/deno/ ? 😅
