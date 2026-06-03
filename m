From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surf: fix build and force use of X11
Date: Wed, 03 Jun 2026 20:19:50 +0000
Message-ID: <508345.r4422439884@nixpkgs.nixlore.dev>
In-Reply-To: <508345@nixpkgs.nixlore.dev>
References: <508345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508345#pullrequestreview-4422439884
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds on {x86_64,aarch64}-linux, and can render some basic webpages on my x86_64-linux machine (e.g. `[store path]/bin/surf https://html.duckduckgo.com`). Diff looks fine as well.

Backlinking to #360897, as this is probably one of the last blockers there.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
