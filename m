From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-multipart: 0.0.30 -> 0.0.32
Date: Fri, 17 Jul 2026 00:39:57 +0000
Message-ID: <541094.c4997849422@nixpkgs.nixlore.dev>
In-Reply-To: <541094@nixpkgs.nixlore.dev>
References: <541094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541094#issuecomment-4997849422
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-541094-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-541094-to-staging-26.05
git switch --create backport-541094-to-staging-26.05
git cherry-pick -x 2c350d98c2bacb28861a14d7065d53f2aacc2a8d
```
