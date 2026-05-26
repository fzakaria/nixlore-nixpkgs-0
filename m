From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.paramiko: 4.0.0 -> 5.0.0
Date: Tue, 26 May 2026 16:44:42 +0000
Message-ID: <523673.c4546366199@nixpkgs.nixlore.dev>
In-Reply-To: <523673@nixpkgs.nixlore.dev>
References: <523673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523673#issuecomment-4546366199
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-523673-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-523673-to-staging-25.11
git switch --create backport-523673-to-staging-25.11
git cherry-pick -x c146bd0855981393886d773bf056bc0039bcd64b 30a78f292564a1d67ba2eff1701bc268d21bbb1b a8643c627799de71d9f10605370b8ed3a478a8b2
```
