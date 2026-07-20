From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mopidy: 3.4.2 -> 4.0.5
Date: Mon, 20 Jul 2026 12:40:05 +0000
Message-ID: <543550.rc3614323039@nixpkgs.nixlore.dev>
In-Reply-To: <543550.rc3613886329@nixpkgs.nixlore.dev>
References: <543550@nixpkgs.nixlore.dev> <543550.rc3613886329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543550#discussion_r3614323039
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/youtube-cache-metadata.patch b/pkgs/applications/audio/mopidy/youtube-cache-metadata.patch
> @@ -0,0 +1,24 @@
> +--- a/mopidy_youtube/youtube.py

It was a local compatibility patch. I have now upstreamed the fix as https://github.com/natumbri/mopidy-youtube/pull/265 and replaced the local patch file with `fetchpatch` entries pinned to the exact upstream PR commits.
