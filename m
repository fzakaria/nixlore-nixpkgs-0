From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: 1.4.3 -> 1.4.4
Date: Fri, 03 Apr 2026 15:41:12 +0000
Message-ID: <501256.c4183992495@nixpkgs.nixlore.dev>
In-Reply-To: <501256@nixpkgs.nixlore.dev>
References: <501256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501256#issuecomment-4183992495
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-501256-to-release-25.11 origin/release-25.11
cd .worktree/backport-501256-to-release-25.11
git switch --create backport-501256-to-release-25.11
git cherry-pick -x 86673c5112a5ad2658897bf84f0a166687e457a3
```
