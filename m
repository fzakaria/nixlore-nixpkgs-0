From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: add patches for CVE-2026-119586
Date: Tue, 24 Nov 2026 18:25:51 +0000
Message-ID: <591125.c7140634327@nixpkgs.nixlore.dev>
In-Reply-To: <591125@nixpkgs.nixlore.dev>
References: <591125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591125#issuecomment-7140634327
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-591125-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-591125-to-staging-26.05
git switch --create backport-591125-to-staging-26.05
git cherry-pick -x 3f3a74f250ade5aec1999a19f35e48670b5f2fcd
```
