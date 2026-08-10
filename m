From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul: 1.22.7 -> 2.0.2
Date: Mon, 10 Aug 2026 10:10:56 +0000
Message-ID: <526955.c5238793263@nixpkgs.nixlore.dev>
In-Reply-To: <526955@nixpkgs.nixlore.dev>
References: <526955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526955#issuecomment-5238793263
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-ryantm Do you happen to have some info on this?

> Can one see the logs somewhere that @r-ryantm makes?

`NIXPKGS_ALLOW_UNFREE=1 NIX_PATH=nixpkgs=. nix-build --no-out-link '<nixpkgs>' -A consul.tests` passes for me on my machine, so not sure what exact failure the bot got.
