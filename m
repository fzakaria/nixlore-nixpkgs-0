From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rectangle: 0.88 -> 0.89
Date: Thu, 24 Jul 2025 13:21:58 +0000
Message-ID: <427565.c3113462872@nixpkgs.nixlore.dev>
In-Reply-To: <427565@nixpkgs.nixlore.dev>
References: <427565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427565#issuecomment-3113462872
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-427565-to-release-25.05 origin/release-25.05
cd .worktree/backport-427565-to-release-25.05
git switch --create backport-427565-to-release-25.05
git cherry-pick -x 66cbc208f66cc0e75b36918878cae3da509dce8d
```
