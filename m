From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: 2025.12.5 -> 2025.12.6
Date: Mon, 22 Jun 2026 18:57:57 +0000
Message-ID: <533510.c4771882594@nixpkgs.nixlore.dev>
In-Reply-To: <533510@nixpkgs.nixlore.dev>
References: <533510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533510#issuecomment-4771882594
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-533510-to-release-25.11 origin/release-25.11
cd .worktree/backport-533510-to-release-25.11
git switch --create backport-533510-to-release-25.11
git cherry-pick -x 3f27227787106a335d5c3b21852ac12861963cd1
```
