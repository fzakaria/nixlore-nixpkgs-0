From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zellij[-unwrapped]: 0.45.0 -> 0.45.1
Date: Tue, 08 Sep 2026 08:25:56 +0000
Message-ID: <557803.c5581763401@nixpkgs.nixlore.dev>
In-Reply-To: <557803@nixpkgs.nixlore.dev>
References: <557803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557803#issuecomment-5581763401
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-557803-to-release-26.05 origin/release-26.05
cd .worktree/backport-557803-to-release-26.05
git switch --create backport-557803-to-release-26.05
git cherry-pick -x 3b633fee10274c41cfff11c15c49e51ac97d195e
```
