From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Thu, 26 Feb 2026 02:41:46 +0000
Message-ID: <492341.rc2856587339@nixpkgs.nixlore.dev>
In-Reply-To: <492341.patch.7684cfcfeec8@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev> <492341.patch.7684cfcfeec8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#discussion_r2856587339
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/shairport-sync.patch b/pkgs/by-name/mu/music-assistant/shairport-sync.patch
> @@ -0,0 +1,32 @@
> [...]
> + 
> +-    if shairport_binary := await check_shairport_sync(
> +-        os.path.join(base_path, f"shairport-sync-{system}-{architecture}")
> +-    ):
> +-        return shairport_binary
> +-
> +-    # If no bundled binary, check system PATH
> ++    # Check system PATH

Same
