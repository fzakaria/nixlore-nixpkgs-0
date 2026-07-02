From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.protego: 0.6.1 -> 0.6.2
Date: Thu, 02 Jul 2026 15:50:22 +0000
Message-ID: <537428.c4867639113@nixpkgs.nixlore.dev>
In-Reply-To: <537428@nixpkgs.nixlore.dev>
References: <537428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537428#issuecomment-4867639113
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-537428-to-release-26.05 origin/release-26.05
cd .worktree/backport-537428-to-release-26.05
git switch --create backport-537428-to-release-26.05
git cherry-pick -x 8f527adf983f4268f54bbac553833e0bf54f569c
```
