From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] media-downloader: add more extraPackages
Date: Thu, 09 Jul 2026 08:40:48 +0000
Message-ID: <517753.c4923228456@nixpkgs.nixlore.dev>
In-Reply-To: <517753@nixpkgs.nixlore.dev>
References: <517753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517753#issuecomment-4923228456
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lux` has been disabled. https://github.com/mhogomchungu/media-downloader/commit/cec6652a619b2ea5f4aced37b858046397d2d13b
`quickjs` is the js runtime for `yt-dlp`, we can't handle it here. https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/yt/yt-dlp/package.nix#L7
