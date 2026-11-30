From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: 6.1.4 -> 6.2.1
Date: Mon, 30 Nov 2026 09:06:15 +0000
Message-ID: <595173.c7273745650@nixpkgs.nixlore.dev>
In-Reply-To: <595173@nixpkgs.nixlore.dev>
References: <595173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595173#issuecomment-7273745650
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-595173-to-release-26.11 origin/release-26.11
cd .worktree/backport-595173-to-release-26.11
git switch --create backport-595173-to-release-26.11
git cherry-pick -x a78e79bbd340e39e8ce495567d07934740580bb7
```
