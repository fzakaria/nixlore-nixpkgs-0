From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 16.0.6 -> 17.0.1, forgejo-lts: 15.0.10 -> 15.0.11
Date: Tue, 27 Oct 2026 03:15:42 +0000
Message-ID: <574538.c6432853457@nixpkgs.nixlore.dev>
In-Reply-To: <574538@nixpkgs.nixlore.dev>
References: <574538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574538#issuecomment-6432853457
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-574538-to-release-26.05 origin/release-26.05
cd .worktree/backport-574538-to-release-26.05
git switch --create backport-574538-to-release-26.05
git cherry-pick -x a2014b647a25ed01a3c9703ee4c8a78d80c4ff44 3e91c285f22c714bf2d8ab72219832e4d6bedb53
```
