From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Dynamic music pill
Date: Mon, 13 Apr 2026 16:32:30 +0000
Message-ID: <509619.c4238034256@nixpkgs.nixlore.dev>
In-Reply-To: <509619@nixpkgs.nixlore.dev>
References: <509619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509619#issuecomment-4238034256
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for contributing.

This is already packaged in unstable, due to gnome extensions being automatically scraped: https://search.nixos.org/packages?channel=unstable&show=gnomeExtensions.dynamic-music-pill

If you want to use said package in stable I'd suggest you backport that entry in [`pkgs/desktops/gnome/extensions/extensions.json`](https://github.com/NixOS/nixpkgs/blob/8c9b6e601423414ac9341d10b42ed5d7b566e412/pkgs/desktops/gnome/extensions/extensions.json) (at line 12073) or wait for the 26.05 beta, it will release soon.
