From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] decent-sampler: 1.15.5 -> 1.16.0
Date: Wed, 11 Mar 2026 20:49:20 +0000
Message-ID: <498562.c4042121687@nixpkgs.nixlore.dev>
In-Reply-To: <498562@nixpkgs.nixlore.dev>
References: <498562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498562#issuecomment-4042121687
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-498562-to-release-25.11 origin/release-25.11
cd .worktree/backport-498562-to-release-25.11
git switch --create backport-498562-to-release-25.11
git cherry-pick -x 5efde86201fc2885c4f5c0c389a1c9da13aac690
```
