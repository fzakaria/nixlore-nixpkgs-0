From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcl8Packages.tclreadline: 2.4.1 -> 2.5.0
Date: Tue, 22 Sep 2026 08:09:11 +0000
Message-ID: <564089.c5773196062@nixpkgs.nixlore.dev>
In-Reply-To: <564089@nixpkgs.nixlore.dev>
References: <564089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564089#issuecomment-5773196062
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-564089-to-release-26.05 origin/release-26.05
cd .worktree/backport-564089-to-release-26.05
git switch --create backport-564089-to-release-26.05
git cherry-pick -x 50a0e86db969d3dd94a0bf011368156386387275
```
