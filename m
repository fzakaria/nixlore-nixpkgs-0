From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-bundle: unstable-2023-08-18 -> 0.9.0
Date: Mon, 01 Dec 2025 14:56:48 +0000
Message-ID: <465636.c3597008044@nixpkgs.nixlore.dev>
In-Reply-To: <465636@nixpkgs.nixlore.dev>
References: <465636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465636#issuecomment-3597008044
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-465636-to-release-25.05 origin/release-25.05
cd .worktree/backport-465636-to-release-25.05
git switch --create backport-465636-to-release-25.05
git cherry-pick -x c5d1279a4d0149326f139b26d9ac7b79e5d4e9a8 7a6dab87e68048516587f9ed033524ea9df8ab2f fc1e10e42d4d5cdebd1282578109ba2b1a0d0b47
```
