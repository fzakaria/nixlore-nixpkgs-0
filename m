From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: 3.2.22 -> 3.2.24
Date: Fri, 03 Oct 2025 21:14:23 +0000
Message-ID: <448146.c3367232617@nixpkgs.nixlore.dev>
In-Reply-To: <448146@nixpkgs.nixlore.dev>
References: <448146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448146#issuecomment-3367232617
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-448146-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-448146-to-staging-25.05
git switch --create backport-448146-to-staging-25.05
git cherry-pick -x ba18d8224ce1ca6ced12b21f1a497944322916db
```
