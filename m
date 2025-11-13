From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scom: 1.2.1 -> 1.2.2
Date: Thu, 13 Nov 2025 16:46:15 +0000
Message-ID: <461278.c3528730722@nixpkgs.nixlore.dev>
In-Reply-To: <461278@nixpkgs.nixlore.dev>
References: <461278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461278#issuecomment-3528730722
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-461278-to-release-25.05 origin/release-25.05
cd .worktree/backport-461278-to-release-25.05
git switch --create backport-461278-to-release-25.05
git cherry-pick -x 0a63736ef7317321fc02678d1f294109a30613c9
```
