From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bookstack: 25.07.1 -> 25.07.2
Date: Fri, 29 Aug 2025 06:06:51 +0000
Message-ID: <438136.c3235835496@nixpkgs.nixlore.dev>
In-Reply-To: <438136@nixpkgs.nixlore.dev>
References: <438136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438136#issuecomment-3235835496
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-438136-to-release-25.05 origin/release-25.05
cd .worktree/backport-438136-to-release-25.05
git switch --create backport-438136-to-release-25.05
git cherry-pick -x 108805c6deee16a4a5e1a7071c5ecb4b014066fe
```
