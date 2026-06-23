From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] claude-code: 2.1.183 -> 2.1.185
Date: Tue, 23 Jun 2026 01:30:38 +0000
Message-ID: <534041.c4774783245@nixpkgs.nixlore.dev>
In-Reply-To: <534041@nixpkgs.nixlore.dev>
References: <534041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534041#issuecomment-4774783245
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-534041-to-release-26.05 origin/release-26.05
cd .worktree/backport-534041-to-release-26.05
git switch --create backport-534041-to-release-26.05
git cherry-pick -x 164dc6f1b0f2d061ce9470b308367daff4202261 f1b5f9e364b0e906482c4efef4268b6909099e71
```
