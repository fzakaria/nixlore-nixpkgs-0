From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: bridgesense -> saadndm
Date: Sun, 25 Jan 2026 23:56:32 +0000
Message-ID: <483761.c3797423506@nixpkgs.nixlore.dev>
In-Reply-To: <483761@nixpkgs.nixlore.dev>
References: <483761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483761#issuecomment-3797423506
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-483761-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-483761-to-staging-25.11
git switch --create backport-483761-to-staging-25.11
git cherry-pick -x e39a870f7099a1a6b0169e514dd79aaa9a557afd
```
