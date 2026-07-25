From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shell: pin a Nixpkgs that supports x86_64-darwin
Date: Sat, 25 Jul 2026 01:44:54 +0000
Message-ID: <545390.c5076130508@nixpkgs.nixlore.dev>
In-Reply-To: <545390@nixpkgs.nixlore.dev>
References: <545390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545390#issuecomment-5076130508
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-545390-to-release-26.05 origin/release-26.05
cd .worktree/backport-545390-to-release-26.05
git switch --create backport-545390-to-release-26.05
git cherry-pick -x f86bce24974ec79a2d5e2c3668bde6475baf36cd
```
