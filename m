From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: 3.2.18 -> 3.2.20
Date: Thu, 07 Aug 2025 15:58:24 +0000
Message-ID: <431182.c3164824055@nixpkgs.nixlore.dev>
In-Reply-To: <431182@nixpkgs.nixlore.dev>
References: <431182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431182#issuecomment-3164824055
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-431182-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-431182-to-staging-25.05
git switch --create backport-431182-to-staging-25.05
git cherry-pick -x d9e041f0e9b794413d392c8d4c704a0fae49b344
```
