From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss_esr: 3.101.2 -> 3.112.1
Date: Wed, 27 Aug 2025 02:57:35 +0000
Message-ID: <437365.c3226576103@nixpkgs.nixlore.dev>
In-Reply-To: <437365@nixpkgs.nixlore.dev>
References: <437365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437365#issuecomment-3226576103
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-437365-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-437365-to-staging-25.05
git switch --create backport-437365-to-staging-25.05
git cherry-pick -x b2de0f2f9c7090f0dc1e973248a14189dd26f1d5
```
