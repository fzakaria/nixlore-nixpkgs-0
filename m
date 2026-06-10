From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] taler-wallet-core: update pnpm & fetcher versions
Date: Wed, 10 Jun 2026 05:54:41 +0000
Message-ID: <530015.c4667010312@nixpkgs.nixlore.dev>
In-Reply-To: <530015@nixpkgs.nixlore.dev>
References: <530015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530015#issuecomment-4667010312
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To reproduce the failure, build `pnpm-fixup-state-db.override { nodejs = nodejs-slim_24; }` in release-26.05.
