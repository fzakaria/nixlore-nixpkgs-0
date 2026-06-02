From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl2-compat: fix build on musl
Date: Tue, 02 Jun 2026 18:14:17 +0000
Message-ID: <527130.r4412462016@nixpkgs.nixlore.dev>
In-Reply-To: <527130@nixpkgs.nixlore.dev>
References: <527130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527130#pullrequestreview-4412462016
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I am on board with this.
I confirmed:
- fail on `pkgsMusl.SDL2` (with a stripped down sdl3 to avoid big builds, disabling ALL the knobs)
- fix on `pkgsMusl.SDL2` (same stripped sdl3)
- build on glibc `aarch64-llinux` and `x86_64-linux`
- build on `aarch64-darwin` (community builder)

@jansol feel free to merge via bot, rubber stamp from committer should make the bot allow that. You did the initial review. If not, i'll hit the button some time tomorrow.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
