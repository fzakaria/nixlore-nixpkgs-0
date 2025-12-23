From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] organicmaps: 2025.11.26-5 -> 2025.12.16-16
Date: Tue, 23 Dec 2025 15:20:37 +0000
Message-ID: <472605.c3687010059@nixpkgs.nixlore.dev>
In-Reply-To: <472605@nixpkgs.nixlore.dev>
References: <472605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472605#issuecomment-3687010059
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-472605-to-release-25.11 origin/release-25.11
cd .worktree/backport-472605-to-release-25.11
git switch --create backport-472605-to-release-25.11
git cherry-pick -x 74087c79c94daecb988eaf6e8de0b078a155a6e8
```
