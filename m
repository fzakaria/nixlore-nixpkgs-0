From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: move to by-name
Date: Fri, 06 Feb 2026 06:06:43 +0000
Message-ID: <487347.c3858215649@nixpkgs.nixlore.dev>
In-Reply-To: <487347@nixpkgs.nixlore.dev>
References: <487347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487347#issuecomment-3858215649
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-487347-to-release-25.11 origin/release-25.11
cd .worktree/backport-487347-to-release-25.11
git switch --create backport-487347-to-release-25.11
git cherry-pick -x cd54639772608b0ce123683aedb5345c613aa535
```
