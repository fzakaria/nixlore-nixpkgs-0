From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envoy: 1.36.2 -> 1.36.5
Date: Thu, 12 Mar 2026 21:51:50 +0000
Message-ID: <498994.c4050422526@nixpkgs.nixlore.dev>
In-Reply-To: <498994@nixpkgs.nixlore.dev>
References: <498994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498994#issuecomment-4050422526
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-498994-to-release-25.11 origin/release-25.11
cd .worktree/backport-498994-to-release-25.11
git switch --create backport-498994-to-release-25.11
git cherry-pick -x 8934204212995a0f76e486e0b3a498c3f58978cd
```
