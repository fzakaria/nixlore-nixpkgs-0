From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coturn: 4.8.0 -> 4.9.0
Date: Thu, 26 Feb 2026 23:49:18 +0000
Message-ID: <493576.c3969906270@nixpkgs.nixlore.dev>
In-Reply-To: <493576@nixpkgs.nixlore.dev>
References: <493576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493576#issuecomment-3969906270
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-493576-to-release-25.11 origin/release-25.11
cd .worktree/backport-493576-to-release-25.11
git switch --create backport-493576-to-release-25.11
git cherry-pick -x b5e97b8345979056179d25dae2cf585a9fdc1cd7
```
