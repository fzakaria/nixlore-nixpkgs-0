From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluidsynth: 2.5.5 -> 2.5.6
Date: Thu, 16 Jul 2026 03:55:52 +0000
Message-ID: <542426.c4987993155@nixpkgs.nixlore.dev>
In-Reply-To: <542426@nixpkgs.nixlore.dev>
References: <542426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542426#issuecomment-4987993155
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-542426-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-542426-to-staging-26.05
git switch --create backport-542426-to-staging-26.05
git cherry-pick -x 33f1076b16c9ee1ffe9e8b7c667b231e1cd2620d 68a131f652e821c0f26995927e686448b590bfda
```
