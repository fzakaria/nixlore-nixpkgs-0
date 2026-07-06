From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fish: `programs.fish.generateCompletions` fix spaces in filenames
Date: Mon, 06 Jul 2026 16:57:20 +0000
Message-ID: <538723.c4895472783@nixpkgs.nixlore.dev>
In-Reply-To: <538723@nixpkgs.nixlore.dev>
References: <538723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538723#issuecomment-4895472783
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-538723-to-release-26.05 origin/release-26.05
cd .worktree/backport-538723-to-release-26.05
git switch --create backport-538723-to-release-26.05
git cherry-pick -x 69b2e5e0b23098a36cd57ea11df7481291364307
```
