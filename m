From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddev: 1.25.4 -> 1.25.5
Date: Tue, 27 Oct 2026 07:45:44 +0000
Message-ID: <579279.c6436490702@nixpkgs.nixlore.dev>
In-Reply-To: <579279@nixpkgs.nixlore.dev>
References: <579279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579279#issuecomment-6436490702
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-579279-to-release-26.05 origin/release-26.05
cd .worktree/backport-579279-to-release-26.05
git switch --create backport-579279-to-release-26.05
git cherry-pick -x 47637a4686719217e7a44927f933269edb07244f
```
