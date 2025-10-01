From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-128: drop this unmaintained version
Date: Wed, 01 Oct 2025 05:02:22 +0000
Message-ID: <447525.c3354752149@nixpkgs.nixlore.dev>
In-Reply-To: <447525@nixpkgs.nixlore.dev>
References: <447525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447525#issuecomment-3354752149
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-447525-to-release-25.05 origin/release-25.05
cd .worktree/backport-447525-to-release-25.05
git switch --create backport-447525-to-release-25.05
git cherry-pick -x 23dbb5d123d86dc13bb44eef091783adaa70d493
```
