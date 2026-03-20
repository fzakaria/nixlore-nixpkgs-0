From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kernel updates for 2026-03-19
Date: Fri, 20 Mar 2026 06:53:51 +0000
Message-ID: <501448.c4096050348@nixpkgs.nixlore.dev>
In-Reply-To: <501448@nixpkgs.nixlore.dev>
References: <501448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501448#issuecomment-4096050348
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-501448-to-release-25.11 origin/release-25.11
cd .worktree/backport-501448-to-release-25.11
git switch --create backport-501448-to-release-25.11
git cherry-pick -x 10628e4b8a226f98bdd8f0eec92e03bc5281f592 64b68b63e60b60084dab3ad5c8fa8852b230b899 a815e4136b006acc484b836f4970dafc1674a354
```
