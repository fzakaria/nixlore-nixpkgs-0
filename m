From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfding: 1.11.0 -> 1.12.0
Date: Mon, 03 Aug 2026 16:32:41 +0000
Message-ID: <548733.c5169081513@nixpkgs.nixlore.dev>
In-Reply-To: <548733@nixpkgs.nixlore.dev>
References: <548733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548733#issuecomment-5169081513
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-548733-to-release-26.05 origin/release-26.05
cd .worktree/backport-548733-to-release-26.05
git switch --create backport-548733-to-release-26.05
git cherry-pick -x 8da67b34c2c0dcd90e8dfbb9d78637c9868191ba
```
