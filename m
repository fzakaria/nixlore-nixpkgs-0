From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcre2: 10.47 -> 10.48
Date: Sat, 05 Sep 2026 04:34:18 +0000
Message-ID: <558509.c5549368097@nixpkgs.nixlore.dev>
In-Reply-To: <558509@nixpkgs.nixlore.dev>
References: <558509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558509#issuecomment-5549368097
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-558509-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-558509-to-staging-26.05
git switch --create backport-558509-to-staging-26.05
git cherry-pick -x b5c01c4f1b0a0e15980066584318c1510821745d
```
