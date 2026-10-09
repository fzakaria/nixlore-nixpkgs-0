From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melos: 8.2.0 -> 8.9.0
Date: Fri, 09 Oct 2026 18:22:46 +0000
Message-ID: <570810.c6086784104@nixpkgs.nixlore.dev>
In-Reply-To: <570810@nixpkgs.nixlore.dev>
References: <570810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570810#issuecomment-6086784104
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-570810-to-release-26.05 origin/release-26.05
cd .worktree/backport-570810-to-release-26.05
git switch --create backport-570810-to-release-26.05
git cherry-pick -x 9dfd9e22b78a7be5f6e00d2cd407a41608ab6c11
```
