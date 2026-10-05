From: "SquarePeg79" <SquarePeg79@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filen-desktop: fix canvas 3.1.0 GCC 15+ build failure
Date: Mon, 05 Oct 2026 21:57:11 +0000
Message-ID: <569777.c6003867261@nixpkgs.nixlore.dev>
In-Reply-To: <569777@nixpkgs.nixlore.dev>
References: <569777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569777#issuecomment-6003867261
X-GitHub-Login: SquarePeg79
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on x86_64-linux (NixOS, nixos-unstable) as requested.

Built filen-desktop 3.0.53 from this PR's head:

nix-build https://github.com/NixOS/nixpkgs/archive/pull/569777/head.tar.gz -A filen-desktop

- Build succeeds. canvas 3.2.1 compiles and canvas.node is produced (electron 43.7.7, platform linux x64).
- The app launches from ./result/bin/filen-desktop (I ran it with TMPDIR=/tmp to avoid an unrelated "Socket path too long" Electron error from nested nix-shells).


Works for me on x86_64. Thanks for the fix!
