From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: 2025.1.2 -> 2025.2
Date: Mon, 08 Sep 2025 11:31:57 +0000
Message-ID: <431088.c3265871519@nixpkgs.nixlore.dev>
In-Reply-To: <431088@nixpkgs.nixlore.dev>
References: <431088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431088#issuecomment-3265871519
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-431088-to-release-25.05 origin/release-25.05
cd .worktree/backport-431088-to-release-25.05
git switch --create backport-431088-to-release-25.05
git cherry-pick -x 7cccfbddd6a7ae6dda985cccf825b042d5758619 474faab6d769a8e38b7a2e01b36c440d309fa2fe
```
