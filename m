From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OVMF (AAVMF): broken on nixos-unstable?
Date: Thu, 02 Apr 2026 01:31:17 +0000
Message-ID: <485220.c4174036638@nixpkgs.nixlore.dev>
In-Reply-To: <485220@nixpkgs.nixlore.dev>
References: <485220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485220#issuecomment-4174036638
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now have a standalone repo/flake that demonstrates this issue with a `nix run`-able script whose exit code indicates success or failure of boot.

As I indicated earlier, `nixos-unstable` / `nixos-unstable` fails, on `macos`/`aarch64-linux`-guest.

https://github.com/colemickens/ovmf-investigation

Now I feel comfortable pinging maintainers (thanks in advance to said maintainers!):
cc: @adamcstephens @raitobezarius @mjoerg @sigmasquadron
