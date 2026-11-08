From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mailsuite: 2.3.2 -> 2.3.4
Date: Sun, 08 Nov 2026 12:12:26 +0000
Message-ID: <581104.c6721331987@nixpkgs.nixlore.dev>
In-Reply-To: <581104@nixpkgs.nixlore.dev>
References: <581104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581104#issuecomment-6721331987
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-581104-to-release-26.05 origin/release-26.05
cd .worktree/backport-581104-to-release-26.05
git switch --create backport-581104-to-release-26.05
git cherry-pick -x 056ba1d2adb6b2ac487775539354c2709647f60c
```
