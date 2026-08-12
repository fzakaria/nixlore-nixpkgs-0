From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dokieli: update to 0-unstable-2026-08-10, fix license
Date: Wed, 12 Aug 2026 16:05:52 +0000
Message-ID: <551891.c5269314897@nixpkgs.nixlore.dev>
In-Reply-To: <551891@nixpkgs.nixlore.dev>
References: <551891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551891#issuecomment-5269314897
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-551891-to-release-26.05 origin/release-26.05
cd .worktree/backport-551891-to-release-26.05
git switch --create backport-551891-to-release-26.05
git cherry-pick -x 194d2cb355ce90d5be35a384ec52d9917e6f6bfc 6e76e11deec272792042bcebddb63ce72724502f
```
