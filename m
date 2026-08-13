From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.146.0 -> 0.147.0
Date: Thu, 13 Aug 2026 19:38:03 +0000
Message-ID: <550443.c5285519596@nixpkgs.nixlore.dev>
In-Reply-To: <550443@nixpkgs.nixlore.dev>
References: <550443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550443#issuecomment-5285519596
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-550443-to-release-26.05 origin/release-26.05
cd .worktree/backport-550443-to-release-26.05
git switch --create backport-550443-to-release-26.05
git cherry-pick -x 0753abf47c9efa535e3589674e19069c4bae5f9a
```
