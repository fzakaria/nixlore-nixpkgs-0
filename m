From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: 1.39.1 -> 1.39.2
Date: Thu, 20 Aug 2026 17:42:27 +0000
Message-ID: <553809.c5359565085@nixpkgs.nixlore.dev>
In-Reply-To: <553809@nixpkgs.nixlore.dev>
References: <553809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553809#issuecomment-5359565085
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-nixos-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-nixos-26.05
git worktree add -d .worktree/backport-553809-to-staging-nixos-26.05 origin/staging-nixos-26.05
cd .worktree/backport-553809-to-staging-nixos-26.05
git switch --create backport-553809-to-staging-nixos-26.05
git cherry-pick -x f66aa0de15ccb5063d29038d6624e7db888e0622
```
