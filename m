From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lubelogger: 1.7.3 -> 1.7.4
Date: Sun, 22 Nov 2026 21:18:29 +0000
Message-ID: <578870.c7085949989@nixpkgs.nixlore.dev>
In-Reply-To: <578870@nixpkgs.nixlore.dev>
References: <578870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578870#issuecomment-7085949989
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-578870-to-release-26.05 origin/release-26.05
cd .worktree/backport-578870-to-release-26.05
git switch --create backport-578870-to-release-26.05
git cherry-pick -x e9aa405fcc93b8b246e2161eb4fe37252cb99dba
```
