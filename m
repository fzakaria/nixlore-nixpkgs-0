From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: 12.11.2 -> 12.11.3
Date: Sun, 29 Nov 2026 14:06:55 +0000
Message-ID: <594946.c7257051031@nixpkgs.nixlore.dev>
In-Reply-To: <594946@nixpkgs.nixlore.dev>
References: <594946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594946#issuecomment-7257051031
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-594946-to-release-26.11 origin/release-26.11
cd .worktree/backport-594946-to-release-26.11
git switch --create backport-594946-to-release-26.11
git cherry-pick -x c466c49480a1220a5d6f9ed932bd2e69436583c6
```
