From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: fix build with latest OpenSSL
Date: Fri, 04 Sep 2026 09:21:38 +0000
Message-ID: <559648.c5538378974@nixpkgs.nixlore.dev>
In-Reply-To: <559648@nixpkgs.nixlore.dev>
References: <559648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559648#issuecomment-5538378974
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-559648-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-559648-to-staging-26.05
git switch --create backport-559648-to-staging-26.05
git cherry-pick -x 246165202148b337b50e5f2b20c5d9c4fc6d5882
```
