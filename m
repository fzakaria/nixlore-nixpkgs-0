From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat-uos: fix build and 4.0.1.12 -> 4.1.0.12
Date: Wed, 05 Nov 2025 17:59:34 +0000
Message-ID: <458335.c3492617162@nixpkgs.nixlore.dev>
In-Reply-To: <458335@nixpkgs.nixlore.dev>
References: <458335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458335#issuecomment-3492617162
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-458335-to-release-25.05 origin/release-25.05
cd .worktree/backport-458335-to-release-25.05
git switch --create backport-458335-to-release-25.05
git cherry-pick -x 20d11505de5f295d5f14c288854f760a44b0edf4
```
