From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcdemu: 3.3.0 -> 3.3.1
Date: Thu, 18 Jun 2026 18:18:33 +0000
Message-ID: <531493.c4744907289@nixpkgs.nixlore.dev>
In-Reply-To: <531493@nixpkgs.nixlore.dev>
References: <531493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531493#issuecomment-4744907289
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-531493-to-release-26.05 origin/release-26.05
cd .worktree/backport-531493-to-release-26.05
git switch --create backport-531493-to-release-26.05
git cherry-pick -x 038f1c02e07b7ff14f3b173668a9a3876a7dc360
```
