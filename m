From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] wgnord: 0.2.1 -> 0.2.2
Date: Fri, 18 Sep 2026 02:37:05 +0000
Message-ID: <564414.r5243718469@nixpkgs.nixlore.dev>
In-Reply-To: <564414@nixpkgs.nixlore.dev>
References: <564414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564414#pullrequestreview-5243718469
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Backport of #562767 to `release-26.05`.

Verified:
- Content is identical to the merged change on `master` — same result blob, single commit with a proper `cherry picked from commit 0d761b20...` marker.
- `release-26.05` is still on 0.2.1, so this is a clean patch-version update.
- 0.2.2 source hash re-checked against the upstream tarball and matches.
- The resholve adjustments are correct for 0.2.2: `gawk` for the new `status` function, `template.conf` installation + substitution, and the `query` alias rewritten as a function so resholve can resolve `curl`.

Acceptable for the release per CONTRIBUTING ("patch versions with fixes"). Built/tested on `master`; the checks on this branch were still finishing at the time of review.

Heads-up for the merger: the merge-bot can't merge this one, since `wgnord` has no maintainers registered on `release-26.05` yet (the `novalkun` adoption is part of this very backport), so this needs a committer to merge.

Reviewed-by: novalkun <novalkun@users.noreply.github.com>
