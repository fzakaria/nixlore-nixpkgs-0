From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: 6.1.8 -> 6.2.0
Date: Sat, 07 Nov 2026 21:40:29 +0000
Message-ID: <552209.c6713368207@nixpkgs.nixlore.dev>
In-Reply-To: <552209@nixpkgs.nixlore.dev>
References: <552209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552209#issuecomment-6713368207
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-552209-to-release-26.05 origin/release-26.05
cd .worktree/backport-552209-to-release-26.05
git switch --create backport-552209-to-release-26.05
git cherry-pick -x 5d84c021dff59b1b49965b7fc00b82d6dfcafd7b
```
