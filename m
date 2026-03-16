From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.11] traefik: 3.6.8 -> 3.6.10
Date: Mon, 16 Mar 2026 09:09:08 +0000
Message-ID: <499102.r3952380034@nixpkgs.nixlore.dev>
In-Reply-To: <499102@nixpkgs.nixlore.dev>
References: <499102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499102#pullrequestreview-3952380034
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can we `cherry-pick -x` the 2 commits instead of bundling them into one single commit to ensure traceability?

f0a10e19685dc5e5934e6aedab511d9f817fa2b2 and ec23e8451b5cde3a2a73a1db5f93d81df2cdfd49

That's why the CI is unhappy
https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests
