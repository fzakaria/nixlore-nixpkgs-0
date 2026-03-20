From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irpf: 2025-1.7 -> 2026-1.0
Date: Fri, 20 Mar 2026 20:48:36 +0000
Message-ID: <501723.c4100875365@nixpkgs.nixlore.dev>
In-Reply-To: <501723@nixpkgs.nixlore.dev>
References: <501723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501723#issuecomment-4100875365
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-501723-to-release-25.11 origin/release-25.11
cd .worktree/backport-501723-to-release-25.11
git switch --create backport-501723-to-release-25.11
git cherry-pick -x 16babc3051a45e1a28d76c79f449595e4c9a0698
```
