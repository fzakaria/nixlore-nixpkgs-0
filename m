From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: switch to nodejs-slim
Date: Wed, 10 Jun 2026 09:54:35 +0000
Message-ID: <514575.c4668838769@nixpkgs.nixlore.dev>
In-Reply-To: <514575@nixpkgs.nixlore.dev>
References: <514575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514575#issuecomment-4668838769
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-514575-to-release-26.05 origin/release-26.05
cd .worktree/backport-514575-to-release-26.05
git switch --create backport-514575-to-release-26.05
git cherry-pick -x 36b6c90e6b2a4189806cc4859ce9756a522cfbed
```
