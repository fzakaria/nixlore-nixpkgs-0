From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heimdall-proxy: 0.17.13 -> 0.17.14
Date: Mon, 11 May 2026 22:15:55 +0000
Message-ID: <514102.c4425607210@nixpkgs.nixlore.dev>
In-Reply-To: <514102@nixpkgs.nixlore.dev>
References: <514102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514102#issuecomment-4425607210
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-514102-to-release-25.11 origin/release-25.11
cd .worktree/backport-514102-to-release-25.11
git switch --create backport-514102-to-release-25.11
git cherry-pick -x 64381b15766f2f5d3f7f4df365f3c26052d33bcf
```
