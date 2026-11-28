From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliproxyapi: 8.1.4 -> 8.1.8
Date: Sat, 28 Nov 2026 17:28:50 +0000
Message-ID: <594637.c7243048371@nixpkgs.nixlore.dev>
In-Reply-To: <594637@nixpkgs.nixlore.dev>
References: <594637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594637#issuecomment-7243048371
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-594637-to-release-26.11 origin/release-26.11
cd .worktree/backport-594637-to-release-26.11
git switch --create backport-594637-to-release-26.11
git cherry-pick -x 2b36e471d1f9e8d5cd1813c4978345c91ef0091d
```
