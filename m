From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazygit: 0.62.1 -> 0.62.2
Date: Tue, 04 Aug 2026 12:30:18 +0000
Message-ID: <527912.c5179053912@nixpkgs.nixlore.dev>
In-Reply-To: <527912@nixpkgs.nixlore.dev>
References: <527912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527912#issuecomment-5179053912
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-527912-to-release-26.05 origin/release-26.05
cd .worktree/backport-527912-to-release-26.05
git switch --create backport-527912-to-release-26.05
git cherry-pick -x d34fd8db7579f69f9f58b05f18d2fd7235fe7d2c
```
