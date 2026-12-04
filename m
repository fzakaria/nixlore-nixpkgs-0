From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradient: 2.1.0 -> 2.1.1
Date: Fri, 04 Dec 2026 01:29:36 +0000
Message-ID: <597168.c7397893497@nixpkgs.nixlore.dev>
In-Reply-To: <597168@nixpkgs.nixlore.dev>
References: <597168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597168#issuecomment-7397893497
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-597168-to-release-26.11 origin/release-26.11
cd .worktree/backport-597168-to-release-26.11
git switch --create backport-597168-to-release-26.11
git cherry-pick -x 3bc7dd300b49cb6f197f27e0bf2b6783235425a7
```
