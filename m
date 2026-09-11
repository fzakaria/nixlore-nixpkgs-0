From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp3: 1.16.0 -> 1.17.0
Date: Fri, 11 Sep 2026 22:50:28 +0000
Message-ID: <542067.c5641521423@nixpkgs.nixlore.dev>
In-Reply-To: <542067@nixpkgs.nixlore.dev>
References: <542067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542067#issuecomment-5641521423
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-542067-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-542067-to-staging-26.05
git switch --create backport-542067-to-staging-26.05
git cherry-pick -x 54c1571722d897a27a63907f2a28ab5bcdf2cab7
```
