From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 4.6.9 -> 4.6.10
Date: Sat, 21 Nov 2026 14:22:45 +0000
Message-ID: <590193.c7064035858@nixpkgs.nixlore.dev>
In-Reply-To: <590193@nixpkgs.nixlore.dev>
References: <590193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590193#issuecomment-7064035858
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-590193-to-release-26.05 origin/release-26.05
cd .worktree/backport-590193-to-release-26.05
git switch --create backport-590193-to-release-26.05
git cherry-pick -x 71957cfe2dc767e2f8b9d6192124f2a5c376199b
```
