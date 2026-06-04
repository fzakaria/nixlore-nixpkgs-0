From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django_5: 5.2.14 -> 5.2.15
Date: Thu, 04 Jun 2026 00:21:23 +0000
Message-ID: <527788.c4617817783@nixpkgs.nixlore.dev>
In-Reply-To: <527788@nixpkgs.nixlore.dev>
References: <527788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527788#issuecomment-4617817783
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-527788-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-527788-to-staging-25.11
git switch --create backport-527788-to-staging-25.11
git cherry-pick -x 3b5d44bff532312e311282d9768c5204fc8d601a
```
