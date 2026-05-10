From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gitpython: 3.1.46 -> 3.1.50
Date: Sun, 10 May 2026 21:24:46 +0000
Message-ID: <518027.c4416387097@nixpkgs.nixlore.dev>
In-Reply-To: <518027@nixpkgs.nixlore.dev>
References: <518027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518027#issuecomment-4416387097
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-518027-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-518027-to-staging-25.11
git switch --create backport-518027-to-staging-25.11
git cherry-pick -x 883945231a387de7085d5fa2a13eff60634a3f9b
```
