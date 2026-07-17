From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filebrowser: 2.63.15 -> 2.63.18
Date: Fri, 17 Jul 2026 14:57:19 +0000
Message-ID: <536496.c5004550921@nixpkgs.nixlore.dev>
In-Reply-To: <536496@nixpkgs.nixlore.dev>
References: <536496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536496#issuecomment-5004550921
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-536496-to-release-26.05 origin/release-26.05
cd .worktree/backport-536496-to-release-26.05
git switch --create backport-536496-to-release-26.05
git cherry-pick -x eef8a4246e493b8bb814ffcc74375e6818f20732
```
