From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trilium-server: use nixpkgs' node
Date: Sun, 08 Nov 2026 10:39:49 +0000
Message-ID: <584379.c6720460768@nixpkgs.nixlore.dev>
In-Reply-To: <584379@nixpkgs.nixlore.dev>
References: <584379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584379#issuecomment-6720460768
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-584379-to-release-26.05 origin/release-26.05
cd .worktree/backport-584379-to-release-26.05
git switch --create backport-584379-to-release-26.05
git cherry-pick -x bce4814c33aefce04fae66466be7e1e0c82e4721
```
