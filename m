From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-unit: 2.34.1 -> 2.34.2
Date: Tue, 14 Jul 2026 09:44:31 +0000
Message-ID: <541741.c4967682533@nixpkgs.nixlore.dev>
In-Reply-To: <541741@nixpkgs.nixlore.dev>
References: <541741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541741#issuecomment-4967682533
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-541741-to-release-26.05 origin/release-26.05
cd .worktree/backport-541741-to-release-26.05
git switch --create backport-541741-to-release-26.05
git cherry-pick -x 9d935210773f4fc9c266b331f2587d663af2f0c5
```
