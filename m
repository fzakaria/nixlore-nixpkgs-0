From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luanti: 5.18.0 -> 5.18.1
Date: Wed, 02 Dec 2026 18:21:20 +0000
Message-ID: <596186.c7354433507@nixpkgs.nixlore.dev>
In-Reply-To: <596186@nixpkgs.nixlore.dev>
References: <596186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596186#issuecomment-7354433507
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-596186-to-release-26.05 origin/release-26.05
cd .worktree/backport-596186-to-release-26.05
git switch --create backport-596186-to-release-26.05
git cherry-pick -x 058c470a2cdc585d1370b359adcb62668256fa41
```
