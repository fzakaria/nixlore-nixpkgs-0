From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openclaw: 2026.6.5 -> 2026.6.6
Date: Tue, 16 Jun 2026 00:03:33 +0000
Message-ID: <532096.c4713554292@nixpkgs.nixlore.dev>
In-Reply-To: <532096@nixpkgs.nixlore.dev>
References: <532096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532096#issuecomment-4713554292
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
openclaw-pnpm-deps> (node:26467) ExperimentalWarning: SQLite is an experimental feature and might change at any time
openclaw-pnpm-deps> (Use `node --trace-warnings ...` to show where the warning was created)
openclaw-pnpm-deps> fixupPhase completed in 1 minutes 2 seconds
error: hash mismatch in fixed-output derivation '/nix/store/cn8p906xmyvab68ca7m96lyrvrcmd2ld-openclaw-pnpm-deps.drv':
         specified: sha256-D8ujY5Y7ix3/j6Z8ZMAIXnemQ0hDNkheBLsNMMCxBHQ=
            got:    sha256-eADEHT4CW8ffCKwEfQjjrQ63oZQUYmRYymYQpMT8/gY=
error: Cannot build '/nix/store/mk4dwgbmdkqs8q4d2b2ad7y7dx9rxr11-openclaw-2026.6.6.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/xclvb84z7rwim9alfg4dpc2nvbad67xc-openclaw-2026.6.6
error: Build failed due to failed dependency
error: Cannot build '/nix/store/p03ajlhp3gp1c5q852a7i0fi08ib8pp1-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/xri7smncridw5iyy1rvbwkdcm20wpf27-review-shell
error: Build failed due to failed dependency
1 package failed to build:
openclaw

error: build log of '/nix/store/mk4dwgbmdkqs8q4d2b2ad7y7dx9rxr11-openclaw-2026.6.6.drv^*' is not available
```

Not sure why, but it appears the hashes are incorrect. I'm going to try to reproduce locally and see what happens.
