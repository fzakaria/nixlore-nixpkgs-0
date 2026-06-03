From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyjwt: 2.12.1 -> 2.13.0
Date: Wed, 03 Jun 2026 20:39:04 +0000
Message-ID: <526526.c4616514586@nixpkgs.nixlore.dev>
In-Reply-To: <526526@nixpkgs.nixlore.dev>
References: <526526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526526#issuecomment-4616514586
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-526526-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-526526-to-staging-25.11
git switch --create backport-526526-to-staging-25.11
git cherry-pick -x 3b6cda4e40f81fada80e9cc10e040d59a2826a20
```
