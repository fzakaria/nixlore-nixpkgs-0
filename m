From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] secretspec: 0.3.1 -> 0.3.3
Date: Tue, 16 Sep 2025 15:31:47 +0000
Message-ID: <442737.c3299307964@nixpkgs.nixlore.dev>
In-Reply-To: <442737@nixpkgs.nixlore.dev>
References: <442737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442737#issuecomment-3299307964
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-442737-to-release-25.05 origin/release-25.05
cd .worktree/backport-442737-to-release-25.05
git switch --create backport-442737-to-release-25.05
git cherry-pick -x bf5dfce26cb71c8d98024b5f461a6da703c8e965
```
