From: "praseodym" <praseodym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich: 2.7.5 -> 3.0.0
Date: Fri, 03 Jul 2026 08:48:38 +0000
Message-ID: <537930.c4874453422@nixpkgs.nixlore.dev>
In-Reply-To: <537930@nixpkgs.nixlore.dev>
References: <537930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537930#issuecomment-4874453422
X-GitHub-Login: praseodym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to [search.nixpkgs.org](https://search.nixos.org/packages?channel=26.05&query=jellyfin-ffmpeg#show=jellyfin-ffmpeg) jellyfin-ffmpeg does include ffprobe and I can confirm it with `nix shell`:
```
> nix shell nixpkgs#jellyfin-ffmpeg --command ffprobe --version
ffprobe version 7.1.4-Jellyfin Copyright (c) 2007-2026 the FFmpeg developers
```
