From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: 0.2.0-nightly-2025-11-22 -> 0.2.0-nightly-2025-11-29
Date: Sat, 29 Nov 2025 21:57:06 +0000
Message-ID: <466307.c3591967583@nixpkgs.nixlore.dev>
In-Reply-To: <466307@nixpkgs.nixlore.dev>
References: <466307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466307#issuecomment-3591967583
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-466307-to-release-25.11 origin/release-25.11
cd .worktree/backport-466307-to-release-25.11
git switch --create backport-466307-to-release-25.11
git cherry-pick -x 084c030f300b6d62fa4b18651876bc2f93777115
```
