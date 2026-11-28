From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remind: 06.03.06 -> 06.03.09
Date: Sat, 28 Nov 2026 06:16:59 +0000
Message-ID: <594378.c7235195979@nixpkgs.nixlore.dev>
In-Reply-To: <594378@nixpkgs.nixlore.dev>
References: <594378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594378#issuecomment-7235195979
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-594378-to-release-26.05 origin/release-26.05
cd .worktree/backport-594378-to-release-26.05
git switch --create backport-594378-to-release-26.05
git cherry-pick -x 4d993fef096aaf3020342eec44dac1b8ac3b3c06
```
