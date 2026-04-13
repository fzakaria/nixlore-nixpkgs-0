From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plotly: 6.6.0 -> 6.7.0
Date: Mon, 13 Apr 2026 21:01:46 +0000
Message-ID: <509094.r4101928788@nixpkgs.nixlore.dev>
In-Reply-To: <509094@nixpkgs.nixlore.dev>
References: <509094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509094#pullrequestreview-4101928788
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream changelog: https://github.com/plotly/plotly.py/blob/v6.7.0/CHANGELOG.md
Upstream diff: https://github.com/plotly/plotly.py/compare/v6.6.0...v6.7.0

- PR diff LGTM
- Verified that all of `python3{12,13,14}Packages.plotly` build on `x86_64-linux`
- I noticed that the `plotly_get_chrome` binary is broken because we don't package kaleido ≥1.1.0, but that's not a regression.

I'm still waiting for [my nixpkgs-review run](https://github.com/thunze/nixpkgs-review-gha/actions/runs/24362806177) to finish (if it does, might OOM), but apart from that this looks good to me!
