From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: 2026-07-30 -> 2026-08-12
Date: Mon, 14 Sep 2026 11:54:33 +0000
Message-ID: <553067.c5663487163@nixpkgs.nixlore.dev>
In-Reply-To: <553067@nixpkgs.nixlore.dev>
References: <553067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553067#issuecomment-5663487163
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-553067-to-release-26.05 origin/release-26.05
cd .worktree/backport-553067-to-release-26.05
git switch --create backport-553067-to-release-26.05
git cherry-pick -x 1d13917cdb35eadfa1506f1ec19457ab840e40d0
```
