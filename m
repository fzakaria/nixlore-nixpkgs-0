From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgsql-tools: use cacert bundle instead of vendored CA file
Date: Sat, 31 Oct 2026 02:14:46 +0000
Message-ID: <578585.c6537660080@nixpkgs.nixlore.dev>
In-Reply-To: <578585@nixpkgs.nixlore.dev>
References: <578585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578585#issuecomment-6537660080
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-578585-to-release-26.05 origin/release-26.05
cd .worktree/backport-578585-to-release-26.05
git switch --create backport-578585-to-release-26.05
git cherry-pick -x a51bb30db66bd42970144e4967630e7605f5dca2
```
