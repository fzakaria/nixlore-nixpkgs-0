From: "ShawkMusic" <ShawkMusic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple packages won't open anymore after rebuild (chromium, vesktop, signal-desktop, gimp)
Date: Sun, 08 Feb 2026 06:08:26 +0000
Message-ID: <488074.c3866260170@nixpkgs.nixlore.dev>
In-Reply-To: <488074@nixpkgs.nixlore.dev>
References: <488074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488074#issuecomment-3866260170
X-GitHub-Login: ShawkMusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some research and running `sudo nix-store --verify --check-contents --repair` seems to have fixed it.
