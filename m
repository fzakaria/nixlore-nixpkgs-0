From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freshrss: 1.30.2 -> 1.31.0
Date: Tue, 24 Nov 2026 22:52:47 +0000
Message-ID: <577082.c7146750658@nixpkgs.nixlore.dev>
In-Reply-To: <577082@nixpkgs.nixlore.dev>
References: <577082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577082#issuecomment-7146750658
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-577082-to-release-26.05 origin/release-26.05
cd .worktree/backport-577082-to-release-26.05
git switch --create backport-577082-to-release-26.05
git cherry-pick -x f461b3878b046dd6bc2d76a907f72c8f04ce62cb
```
