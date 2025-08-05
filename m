From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postfix: improve migration suggestions
Date: Tue, 05 Aug 2025 10:11:18 +0000
Message-ID: <431114.c3154562721@nixpkgs.nixlore.dev>
In-Reply-To: <431114@nixpkgs.nixlore.dev>
References: <431114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431114#issuecomment-3154562721
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-431114-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-431114-to-staging-25.05
git switch --create backport-431114-to-staging-25.05
git cherry-pick -x 0f63119209067bf3276a82564f9d84f54ed98f5e 81e8a2a5f396b342616f68d02a0d988ccb404bca
```
