From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: 10.07.0 -> 10.07.1
Date: Thu, 04 Jun 2026 04:49:19 +0000
Message-ID: <526484.c4619057414@nixpkgs.nixlore.dev>
In-Reply-To: <526484@nixpkgs.nixlore.dev>
References: <526484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526484#issuecomment-4619057414
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-526484-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-526484-to-staging-25.11
git switch --create backport-526484-to-staging-25.11
git cherry-pick -x 6f5cb5357ce5f049e4571c5fe16afbdb3644e971
```
