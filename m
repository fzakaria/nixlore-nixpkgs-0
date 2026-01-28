From: "av-gal" <av-gal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wine: 10.0->11.0 and wine-staging: 10.20->11.1
Date: Wed, 28 Jan 2026 10:39:13 +0000
Message-ID: <484145.c3810512055@nixpkgs.nixlore.dev>
In-Reply-To: <484145@nixpkgs.nixlore.dev>
References: <484145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484145#issuecomment-3810512055
X-GitHub-Login: av-gal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should add a deprecation warning to the `wine` package since users are now expected to load 32-bit programs through `wine64`. Ideally we would also make that change in all the `nixpkgs` derivations that depend on wine.

Otherwise I think this is fine? I believe the `winbox` build is failing because the `wine64` executable got renamed to `wine`, so hopefully that isn't too much work to fix.
