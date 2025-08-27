From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6, python3Packages.pyside6: 6.9.1 -> 6.9.2
Date: Wed, 27 Aug 2025 15:41:30 +0000
Message-ID: <437556.c3228726528@nixpkgs.nixlore.dev>
In-Reply-To: <437556@nixpkgs.nixlore.dev>
References: <437556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437556#issuecomment-3228726528
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-437556-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-437556-to-staging-25.05
git switch --create backport-437556-to-staging-25.05
git cherry-pick -x 5c99d67b8618876563e7b9eacf7567cc62aeb7fd 2a908a09be474683a8b4adcbef87077d099d03fc
```
