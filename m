From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidromePlugins.listenbrainz-daily-playlist: 5.0.2 -> 6.0.0
Date: Mon, 10 Aug 2026 16:16:16 +0000
Message-ID: <541800.rc3751294210@nixpkgs.nixlore.dev>
In-Reply-To: <541800@nixpkgs.nixlore.dev>
References: <541800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541800#discussion_r3751294210
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -44,6 +44,8 @@
>  
>  - `libgdata` has been removed, as it was archived upstream and relied on the insecure libsoup 2.4.
>  
> +- `navidromePlugins.listenbrainz-daily-playlist` requires Navidrome v0.63.0 or greater to operate.

We have that version in nixpkgs, right? So I am not sure how people should not have it unless they use overlays which we cannot account for anyhow.
