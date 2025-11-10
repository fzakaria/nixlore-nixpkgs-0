From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove in-tree usages of nixpkgs.config.allowUnfree
Date: Mon, 10 Nov 2025 16:45:48 +0000
Message-ID: <460384.c3512779716@nixpkgs.nixlore.dev>
In-Reply-To: <460384@nixpkgs.nixlore.dev>
References: <460384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460384#issuecomment-3512779716
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-460384-to-release-25.05 origin/release-25.05
cd .worktree/backport-460384-to-release-25.05
git switch --create backport-460384-to-release-25.05
git cherry-pick -x cf545496603818c61fba1ef2c4811e1d67476812
```
