From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: update darwin 16 patches
Date: Wed, 02 Sep 2026 08:44:06 +0000
Message-ID: <557567.c5506910446@nixpkgs.nixlore.dev>
In-Reply-To: <557567@nixpkgs.nixlore.dev>
References: <557567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557567#issuecomment-5506910446
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-557567-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-557567-to-staging-26.05
git switch --create backport-557567-to-staging-26.05
git cherry-pick -x 633d317403a7989be9d84ba3b36efe2761f5fb49
```
