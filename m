From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii-data-importer: 1.8.0 -> 1.8.2
Date: Wed, 08 Oct 2025 16:14:01 +0000
Message-ID: <449885.c3382291126@nixpkgs.nixlore.dev>
In-Reply-To: <449885@nixpkgs.nixlore.dev>
References: <449885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449885#issuecomment-3382291126
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-449885-to-release-25.05 origin/release-25.05
cd .worktree/backport-449885-to-release-25.05
git switch --create backport-449885-to-release-25.05
git cherry-pick -x d011eb6b10109819d352e5c2470046786ddc5e4a
```
