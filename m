From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.127.0 -> 1.129.1
Date: Sat, 18 Jul 2026 09:30:39 +0000
Message-ID: <543150.c5010759953@nixpkgs.nixlore.dev>
In-Reply-To: <543150@nixpkgs.nixlore.dev>
References: <543150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543150#issuecomment-5010759953
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-543150-to-release-26.05 origin/release-26.05
cd .worktree/backport-543150-to-release-26.05
git switch --create backport-543150-to-release-26.05
git cherry-pick -x feffe087324be2e993ff19b2925ef02312aacb2f
```
