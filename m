From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] taler-wallet-core: update pnpm & fetcher versions
Date: Wed, 10 Jun 2026 06:34:42 +0000
Message-ID: <530015.c4667250463@nixpkgs.nixlore.dev>
In-Reply-To: <530015@nixpkgs.nixlore.dev>
References: <530015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530015#issuecomment-4667250463
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To reproduce the failure, build `pnpm-fixup-state-db.override { nodejs = nodejs-slim_24; }` in release-26.05.

Sure, but `taler-wallet-core` fails for you with `nodejs-slim_24` whereas it succeeds for me, right? that inconsistency is the issue for me, rather than the nodejs error.
