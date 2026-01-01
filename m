From: "StarryReverie" <StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lx-music-desktop: fix build by pinning nodejs to 22
Date: Thu, 01 Jan 2026 10:28:09 +0000
Message-ID: <475847.c3703520304@nixpkgs.nixlore.dev>
In-Reply-To: <475847@nixpkgs.nixlore.dev>
References: <475847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475847#issuecomment-3703520304
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's weird that it works normally if I run `./result/bin/lx-music-desktop` built by `nix-build -A lx-music-desktop` from the root of my clone of nixpkgs. I'm not sure why it crashed in a nixpkgs-review environment. Anyway, I think it should work as expected and I'll reopen this PR.

Edit: thank you for reopening it for me
