From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: switch after a Nix bump hangs forever on the store migration when a long-lived daemon client (nix-serve/nixd) is connected
Date: Thu, 10 Dec 2026 19:35:29 +0000
Message-ID: <598271.c7598038367@nixpkgs.nixlore.dev>
In-Reply-To: <598271@nixpkgs.nixlore.dev>
References: <598271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598271#issuecomment-7598038367
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210193529.Bcp604gj7iZupCuEBRbBGNkJVwz5qwty7Kau04I0Xug@z>

For me is was neither, it seems it was the nix-daemon already holding the lock. I didn't investigate too deeply as I wanted to just get done with this for now. But `pkill -9 nix-daemon` (wouldn't recommend) did let the process pass. As dirty as it is. That's tbh the worst upgrade experience with NixOS I've had in 8 years, so probably worth a bit more visibility.
