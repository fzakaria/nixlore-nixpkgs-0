From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jenkins: Add Felix Singer as a maintainer
Date: Fri, 12 Dec 2025 14:02:06 +0000
Message-ID: <470054.c3646604680@nixpkgs.nixlore.dev>
In-Reply-To: <470054@nixpkgs.nixlore.dev>
References: <470054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470054#issuecomment-3646604680
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-470054-to-release-25.11 origin/release-25.11
cd .worktree/backport-470054-to-release-25.11
git switch --create backport-470054-to-release-25.11
git cherry-pick -x 3fba5aaa2283d121512384133d7ab59b7bab57ac 5964ba5d9f10dc47e9f30ebcfc981fda34acd26d
```
