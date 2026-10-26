From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-cpp: 1.29.0 -> 1.30.0
Date: Mon, 26 Oct 2026 21:24:08 +0000
Message-ID: <578486.c6427672973@nixpkgs.nixlore.dev>
In-Reply-To: <578486@nixpkgs.nixlore.dev>
References: <578486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578486#issuecomment-6427672973
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-578486-to-release-26.05 origin/release-26.05
cd .worktree/backport-578486-to-release-26.05
git switch --create backport-578486-to-release-26.05
git cherry-pick -x 578eab91111d261b72ffedef3fa66bbbe440b301
```
