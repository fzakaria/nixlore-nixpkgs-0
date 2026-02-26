From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Thu, 26 Feb 2026 02:41:40 +0000
Message-ID: <492341.rc2856587135@nixpkgs.nixlore.dev>
In-Reply-To: <492341.patch.7684cfcfeec8@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev> <492341.patch.7684cfcfeec8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#discussion_r2856587135
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/shairport-sync.patch b/pkgs/by-name/mu/music-assistant/shairport-sync.patch
> @@ -0,0 +1,32 @@
> [...]
> +--- a/music_assistant/providers/airplay_receiver/helpers.py
> ++++ b/music_assistant/providers/airplay_receiver/helpers.py
> +@@ -10,7 +9,7 @@
> + 
> + 
> + async def get_shairport_sync_binary() -> str:
> +-    """Find the shairport-sync binary (bundled or system-installed)."""
> ++    """Find the shairport-sync binary (system-installed)."""

I'd prefer if we didn't need to rebase because of comments.
