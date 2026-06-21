From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: 1.38.2 -> 1.38.3
Date: Sun, 21 Jun 2026 09:55:47 +0000
Message-ID: <518937.c4761587166@nixpkgs.nixlore.dev>
In-Reply-To: <518937@nixpkgs.nixlore.dev>
References: <518937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518937#issuecomment-4761587166
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-518937-to-release-26.05 origin/release-26.05
cd .worktree/backport-518937-to-release-26.05
git switch --create backport-518937-to-release-26.05
git cherry-pick -x 3f846e0169178e89bf366a0e7f08e3407462941f
```
