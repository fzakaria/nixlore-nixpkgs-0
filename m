From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: fix openssl related tests
Date: Sun, 19 Apr 2026 15:21:43 +0000
Message-ID: <510554.c4276207677@nixpkgs.nixlore.dev>
In-Reply-To: <510554@nixpkgs.nixlore.dev>
References: <510554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510554#issuecomment-4276207677
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-510554-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-510554-to-staging-25.11
git switch --create backport-510554-to-staging-25.11
git cherry-pick -x 409f467077b9c82e3d15b2a22b8c5fd26e716dad da8bac81b2e245ce344798abd6159a0d704fa600 f5248024d1a33a17fb381e9afb019b0189b2737c
```
