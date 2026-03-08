From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coredns: 1.14.1 -> 1.14.2
Date: Sun, 08 Mar 2026 20:21:37 +0000
Message-ID: <497951.c4019924573@nixpkgs.nixlore.dev>
In-Reply-To: <497951@nixpkgs.nixlore.dev>
References: <497951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497951#issuecomment-4019924573
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-497951-to-release-25.11 origin/release-25.11
cd .worktree/backport-497951-to-release-25.11
git switch --create backport-497951-to-release-25.11
git cherry-pick -x a80c6030e49dd1d0a7c9d8ba583401708a7ad9ea 676f0cc40c830b93fca9b013f7d90365d365ec0c
```
