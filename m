From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prl-tools: 27.0.3-58680 -> 27.1.0-58756
Date: Fri, 13 Nov 2026 13:00:25 +0000
Message-ID: <585610.c6853687793@nixpkgs.nixlore.dev>
In-Reply-To: <585610@nixpkgs.nixlore.dev>
References: <585610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585610#issuecomment-6853687793
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-585610-to-release-26.05 origin/release-26.05
cd .worktree/backport-585610-to-release-26.05
git switch --create backport-585610-to-release-26.05
git cherry-pick -x c0d96b9691bb548a5905d5e17e5e97386fc2ccc8
```
