From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: 0.29.2 -> 0.29.3
Date: Fri, 29 May 2026 10:40:54 +0000
Message-ID: <525415.c4574007044@nixpkgs.nixlore.dev>
In-Reply-To: <525415@nixpkgs.nixlore.dev>
References: <525415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525415#issuecomment-4574007044
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-525415-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-525415-to-staging-25.11
git switch --create backport-525415-to-staging-25.11
git cherry-pick -x a2e41bb76c7f3b1fca68f135e4029254225c5aa9
```
