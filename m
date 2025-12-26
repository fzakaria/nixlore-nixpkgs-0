From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify: 1.2.75.510 -> 1.2.78.418
Date: Fri, 26 Dec 2025 12:31:07 +0000
Message-ID: <470535.c3692806469@nixpkgs.nixlore.dev>
In-Reply-To: <470535@nixpkgs.nixlore.dev>
References: <470535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470535#issuecomment-3692806469
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I got the hashes by visiting "[web.archive.org/web/20250000000000*/https://download.scdn.co/Spotify.dmg](https://web.archive.org/web/20250000000000*/https://download.scdn.co/Spotify.dmg)" and copying the latest url (same for arm).

There's an update script for spotify, to use it you can run `nix-shell maintainers/scripts/update.nix --argstr skip-prompt true --argstr commit true --argstr package spotify`. This will create a commit that updates to the latest darwin and linux spotify. More info on the update script: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#how-are-update-scripts-executed.
