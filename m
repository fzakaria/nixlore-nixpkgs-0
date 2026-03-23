From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotosocial: 0.21.1 -> 0.21.2
Date: Mon, 23 Mar 2026 17:11:41 +0000
Message-ID: <502677.c4112258818@nixpkgs.nixlore.dev>
In-Reply-To: <502677@nixpkgs.nixlore.dev>
References: <502677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502677#issuecomment-4112258818
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-502677-to-release-25.11 origin/release-25.11
cd .worktree/backport-502677-to-release-25.11
git switch --create backport-502677-to-release-25.11
git cherry-pick -x 0e673cc6799e63e7153f06f3307ad018ddb2bc97
```
