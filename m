From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peacock: 8.10.2 -> 8.11.0
Date: Sat, 28 Nov 2026 20:50:28 +0000
Message-ID: <594652.c7245580080@nixpkgs.nixlore.dev>
In-Reply-To: <594652@nixpkgs.nixlore.dev>
References: <594652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594652#issuecomment-7245580080
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-594652-to-release-26.05 origin/release-26.05
cd .worktree/backport-594652-to-release-26.05
git switch --create backport-594652-to-release-26.05
git cherry-pick -x cee7f9b9ac872825b9ede1df4acfe9c45b54ebd5
```
