From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pdfminer-six: 20250506 -> 20251107
Date: Sat, 06 Dec 2025 20:57:03 +0000
Message-ID: <460222.c3621114189@nixpkgs.nixlore.dev>
In-Reply-To: <460222@nixpkgs.nixlore.dev>
References: <460222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460222#issuecomment-3621114189
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-460222-to-release-25.05 origin/release-25.05
cd .worktree/backport-460222-to-release-25.05
git switch --create backport-460222-to-release-25.05
git cherry-pick -x 0a99ce25da523daf7fcfff3d89108651a115ea4a
```
