From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apko: 1.2.30 -> 1.2.35
Date: Mon, 10 Aug 2026 22:35:27 +0000
Message-ID: <550951.c5246798460@nixpkgs.nixlore.dev>
In-Reply-To: <550951@nixpkgs.nixlore.dev>
References: <550951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550951#issuecomment-5246798460
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-550951-to-release-26.05 origin/release-26.05
cd .worktree/backport-550951-to-release-26.05
git switch --create backport-550951-to-release-26.05
git cherry-pick -x ad6fe71504ff652bd8b52839de83575d15a02c29
```
