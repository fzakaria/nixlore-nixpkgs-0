From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja: 2.5.0 -> 2.6.0
Date: Wed, 16 Sep 2026 07:11:06 +0000
Message-ID: <558648.c5693488603@nixpkgs.nixlore.dev>
In-Reply-To: <558648@nixpkgs.nixlore.dev>
References: <558648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558648#issuecomment-5693488603
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-558648-to-release-26.05 origin/release-26.05
cd .worktree/backport-558648-to-release-26.05
git switch --create backport-558648-to-release-26.05
git cherry-pick -x af7a99386b78c55d803e285bef8cd357cb6bd3da
```
