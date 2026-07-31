From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellium-desktop: init at 0-unstable-2026-07-23
Date: Fri, 31 Jul 2026 13:49:22 +0000
Message-ID: <546102.c5143588323@nixpkgs.nixlore.dev>
In-Reply-To: <546102@nixpkgs.nixlore.dev>
References: <546102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546102#issuecomment-5143588323
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > This is a renaming of `jellyfin-desktop` and should probably be managed accordingly
> > 
> > 
> > `jellyfin-desktop` is the official desktop client for Jellyfin based on QT, this is a port of [andrewrabert/jellium-desktop](https://github.com/andrewrabert/jellium-desktop?rgh-link-date=2026-07-27T17%3A25%3A39Z) which is unofficial and is based on DEF and MPV
> 
> The `jellyfin-desktop` `.nix` file points to the same repo. Go to that URL and you'll be redirected to jellium-desktop.
> 
> https://github.com/NixOS/nixpkgs/blob/8507ef13c07fc501e802cd01409a63c7372b095c/pkgs/by-name/je/jellyfin-desktop/package.nix#L79
> 
> For context:
> 
> [andrewrabert/jellium-desktop#609](https://github.com/andrewrabert/jellium-desktop/issues/609)
> 
> [andrewrabert/jellium-desktop@cbb8f9a](https://github.com/andrewrabert/jellium-desktop/commit/cbb8f9a29b29945283412f07f32f492099bc8144)

Is this still the case? I do not get redirected if i visit https://github.com/jellyfin/jellyfin-desktop.



> This is a renaming of jellyfin-desktop and should probably be managed accordingly

It is not, this is a complete LLM-based rewrite in Rust. Initially this happened within the `jellyfin-desktop` repo, however we never migrated to this rust version, thus `jellyfin-desktop` in `nixpkgs` is still based on the "old" `cpp` implementation which you can find on https://github.com/jellyfin/jellyfin-desktop.
