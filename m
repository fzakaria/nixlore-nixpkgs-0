From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-alertmanager-receiver: 2026.5.20 -> 2026.6.3
Date: Thu, 04 Jun 2026 19:00:55 +0000
Message-ID: <527627.c4625234224@nixpkgs.nixlore.dev>
In-Reply-To: <527627@nixpkgs.nixlore.dev>
References: <527627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527627#issuecomment-4625234224
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-527627-to-release-26.05 origin/release-26.05
cd .worktree/backport-527627-to-release-26.05
git switch --create backport-527627-to-release-26.05
git cherry-pick -x 1006021dec5dba0da0a6804f62053a3a34c5539e
```
