From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: update various
Date: Wed, 02 Sep 2026 19:12:47 +0000
Message-ID: <559228.c5514957146@nixpkgs.nixlore.dev>
In-Reply-To: <559228@nixpkgs.nixlore.dev>
References: <559228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559228#issuecomment-5514957146
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-559228-to-release-26.05 origin/release-26.05
cd .worktree/backport-559228-to-release-26.05
git switch --create backport-559228-to-release-26.05
git cherry-pick -x 14b4e9abf85117eae055a691220f24490c32e567
```
