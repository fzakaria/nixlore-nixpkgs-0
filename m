From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-git: fix tag fetching and restore .git hash compatibility for `postCheckout` PR
Date: Wed, 24 Dec 2025 13:26:44 +0000
Message-ID: <473411.c3689788776@nixpkgs.nixlore.dev>
In-Reply-To: <473411@nixpkgs.nixlore.dev>
References: <473411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473411#issuecomment-3689788776
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`radarr` and `sonarr` fail to build on Darwin, complaining test timeout.

Could someone with MacOS hardware help verify
- Whether these packages build with the `--rebuild` flag.
- Whether they build locally on top of this PR.

Pinging @purcell @nyanloutre @tie (maintainers) and @veprbl (people I know with a working MacOS setup).
