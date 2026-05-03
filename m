From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunvox: 2.1.4 -> 2.1.4d
Date: Sun, 03 May 2026 22:58:21 +0000
Message-ID: <515292.c4367386628@nixpkgs.nixlore.dev>
In-Reply-To: <515292@nixpkgs.nixlore.dev>
References: <515292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515292#issuecomment-4367386628
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-515292-to-release-25.11 origin/release-25.11
cd .worktree/backport-515292-to-release-25.11
git switch --create backport-515292-to-release-25.11
git cherry-pick -x ffbb5fbea8d913fac36e35b2bd412fa30657add0
```
