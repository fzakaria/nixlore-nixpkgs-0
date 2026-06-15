From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.47.2->0.47.4
Date: Mon, 15 Jun 2026 15:30:54 +0000
Message-ID: <531311.c4709552384@nixpkgs.nixlore.dev>
In-Reply-To: <531311@nixpkgs.nixlore.dev>
References: <531311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531311#issuecomment-4709552384
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-531311-to-release-26.05 origin/release-26.05
cd .worktree/backport-531311-to-release-26.05
git switch --create backport-531311-to-release-26.05
git cherry-pick -x 363fc23dd36305ce266339bbcf44b50da17e5002
```
