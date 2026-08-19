From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perfect_dark: 0-unstable-2026-05-29 -> 0-unstable-2026-08-13
Date: Wed, 19 Aug 2026 15:46:34 +0000
Message-ID: <554337.c5344522257@nixpkgs.nixlore.dev>
In-Reply-To: <554337@nixpkgs.nixlore.dev>
References: <554337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554337#issuecomment-5344522257
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-554337-to-release-26.05 origin/release-26.05
cd .worktree/backport-554337-to-release-26.05
git switch --create backport-554337-to-release-26.05
git cherry-pick -x aba85cf9da7d0019b0fc0851e9d75e11b9f365a6
```
