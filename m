From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvimpager: use neovim-unwrapped
Date: Wed, 08 Jul 2026 07:35:53 +0000
Message-ID: <539337.c4912461108@nixpkgs.nixlore.dev>
In-Reply-To: <539337@nixpkgs.nixlore.dev>
References: <539337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539337#issuecomment-4912461108
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> running `nix build .#nvimpager --rebuild` in a loop on my `x86_64-linux` laptop and it isn't failing. Seems to be a flaky test. The failed build output looks like all tests succeeded though 🤔

BTW you can use `nix build -f . nvimpager --rebuild` or `nix-build --check nvimpager` to bypass flakes, so Nix won't try to copy nixpkgs to /nix/store on each build
