From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.asttokens: 3.0.0-unstable-2025-11-08 -> 3.0.1
Date: Tue, 06 Jan 2026 00:49:45 +0000
Message-ID: <475409.c3712615066@nixpkgs.nixlore.dev>
In-Reply-To: <475409@nixpkgs.nixlore.dev>
References: <475409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475409#issuecomment-3712615066
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-475409-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-475409-to-staging-25.11
git switch --create backport-475409-to-staging-25.11
git cherry-pick -x 28c7ec91382fcae46e248ae04b28742f4ecfc2ef
```
