From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitops: 1.15.0 -> 1.16.0
Date: Wed, 30 Sep 2026 20:29:47 +0000
Message-ID: <568454.c5919191274@nixpkgs.nixlore.dev>
In-Reply-To: <568454@nixpkgs.nixlore.dev>
References: <568454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568454#issuecomment-5919191274
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-568454-to-release-26.05 origin/release-26.05
cd .worktree/backport-568454-to-release-26.05
git switch --create backport-568454-to-release-26.05
git cherry-pick -x 756725c6b7d91de548f1d233a1ed7ec538268730
```
