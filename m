From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: 6.11.1 -> 6.11.2
Date: Tue, 01 Sep 2026 04:56:46 +0000
Message-ID: <554378.c5489111101@nixpkgs.nixlore.dev>
In-Reply-To: <554378@nixpkgs.nixlore.dev>
References: <554378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554378#issuecomment-5489111101
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-nixos-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-nixos-26.05
git worktree add -d .worktree/backport-554378-to-staging-nixos-26.05 origin/staging-nixos-26.05
cd .worktree/backport-554378-to-staging-nixos-26.05
git switch --create backport-554378-to-staging-nixos-26.05
git cherry-pick -x 42cfbb8ab7cf8bf2a446395125328393067addb4
```
