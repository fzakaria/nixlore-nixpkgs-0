From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb-compass: 1.49.10 -> 1.49.12
Date: Tue, 29 Sep 2026 07:04:21 +0000
Message-ID: <547967.c5885369828@nixpkgs.nixlore.dev>
In-Reply-To: <547967@nixpkgs.nixlore.dev>
References: <547967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547967#issuecomment-5885369828
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-547967-to-release-26.05 origin/release-26.05
cd .worktree/backport-547967-to-release-26.05
git switch --create backport-547967-to-release-26.05
git cherry-pick -x 1fbeed304854cd1d04928ff40a698fce3052fa08
```
