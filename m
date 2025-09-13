From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/immich: add support for VectorChord
Date: Sat, 13 Sep 2025 16:50:42 +0000
Message-ID: <428568.c3288625349@nixpkgs.nixlore.dev>
In-Reply-To: <428568@nixpkgs.nixlore.dev>
References: <428568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428568#issuecomment-3288625349
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-428568-to-release-25.05 origin/release-25.05
cd .worktree/backport-428568-to-release-25.05
git switch --create backport-428568-to-release-25.05
git cherry-pick -x 1a244577826a5bb1aedcf2eb3350095320ccfb1a fd1994a8b7b262f57ba2d7647c32fd5fd23425b7 0b93bf6c2200343b6c5c6b5ecbca04c92c35e7f0 a9c17c34b1caa83a097177eb003604755a19d404
```
