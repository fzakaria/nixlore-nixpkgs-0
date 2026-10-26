From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legcord: 1.3.0 -> 1.3.1
Date: Mon, 26 Oct 2026 11:57:05 +0000
Message-ID: <578606.c6415412968@nixpkgs.nixlore.dev>
In-Reply-To: <578606@nixpkgs.nixlore.dev>
References: <578606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578606#issuecomment-6415412968
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-578606-to-release-26.05 origin/release-26.05
cd .worktree/backport-578606-to-release-26.05
git switch --create backport-578606-to-release-26.05
git cherry-pick -x 121b7749b90f209ebdcd116cefc6d3b126af0523
```
