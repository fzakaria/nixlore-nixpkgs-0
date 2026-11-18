From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openjdk{8,11,17,21,25}: security updates
Date: Wed, 18 Nov 2026 02:53:53 +0000
Message-ID: <589702.c6967587639@nixpkgs.nixlore.dev>
In-Reply-To: <589702@nixpkgs.nixlore.dev>
References: <589702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589702#issuecomment-6967587639
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-next-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-next-26.05
git worktree add -d .worktree/backport-589702-to-staging-next-26.05 origin/staging-next-26.05
cd .worktree/backport-589702-to-staging-next-26.05
git switch --create backport-589702-to-staging-next-26.05
git cherry-pick -x a9bc603e514630a360d009ff81a2939a190a2603 017b182d2e39c1686ce4cdcb11e76132a9eb45db b3554c550efe7b5d0debb66e1032acb0d6e878ef 64996c3cee359585249bbd1a0892923e13a78760 08a888d2bd9a0605dca25856a4d44ff3fb8fcafb
```
