From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: 1.0.168 -> 1.0.171
Date: Sun, 29 Nov 2026 15:29:37 +0000
Message-ID: <589397.c7258132259@nixpkgs.nixlore.dev>
In-Reply-To: <589397@nixpkgs.nixlore.dev>
References: <589397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589397#issuecomment-7258132259
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-589397-to-release-26.05 origin/release-26.05
cd .worktree/backport-589397-to-release-26.05
git switch --create backport-589397-to-release-26.05
git cherry-pick -x 0798a7f685e3f20aa597582e5abf1302c5ae9823
```
