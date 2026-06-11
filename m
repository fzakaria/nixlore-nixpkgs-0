From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prosody: 13.0.3 -> 13.0.6
Date: Thu, 11 Jun 2026 06:35:49 +0000
Message-ID: <524955.c4677851414@nixpkgs.nixlore.dev>
In-Reply-To: <524955@nixpkgs.nixlore.dev>
References: <524955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524955#issuecomment-4677851414
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-524955-to-release-25.11 origin/release-25.11
cd .worktree/backport-524955-to-release-25.11
git switch --create backport-524955-to-release-25.11
git cherry-pick -x ac641004be0ae7561ea747cdb082c4e84b91ca6e
```
