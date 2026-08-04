From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sftpgo: 2.7.3 -> 2.7.4
Date: Tue, 04 Aug 2026 23:04:15 +0000
Message-ID: <536101.c5185571691@nixpkgs.nixlore.dev>
In-Reply-To: <536101@nixpkgs.nixlore.dev>
References: <536101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536101#issuecomment-5185571691
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-536101-to-release-26.05 origin/release-26.05
cd .worktree/backport-536101-to-release-26.05
git switch --create backport-536101-to-release-26.05
git cherry-pick -x 52316958cb969b7cc7598a84ef8aff024df8908b
```
