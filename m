From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wavelog: 2.2.1 -> 2.2.2
Date: Sun, 04 Jan 2026 17:49:53 +0000
Message-ID: <475730.c3708287736@nixpkgs.nixlore.dev>
In-Reply-To: <475730@nixpkgs.nixlore.dev>
References: <475730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475730#issuecomment-3708287736
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-475730-to-release-25.11 origin/release-25.11
cd .worktree/backport-475730-to-release-25.11
git switch --create backport-475730-to-release-25.11
git cherry-pick -x 85101a149407852a209c8ccc358c377c649dda8c
```
