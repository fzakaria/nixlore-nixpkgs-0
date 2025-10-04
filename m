From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixPackageSets.git: 2.94.0-pre-20250912_d90e4a65812c -> 2.94.0-pre-20250920_3ee839cc5ed4
Date: Sat, 04 Oct 2025 18:54:58 +0000
Message-ID: <444623.c3368476728@nixpkgs.nixlore.dev>
In-Reply-To: <444623@nixpkgs.nixlore.dev>
References: <444623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444623#issuecomment-3368476728
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-444623-to-release-25.05 origin/release-25.05
cd .worktree/backport-444623-to-release-25.05
git switch --create backport-444623-to-release-25.05
git cherry-pick -x 9c29a340beee8298afc24ec4821710698159e512
```
