From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expat: 2.7.2 -> 2.7.3
Date: Sat, 04 Oct 2025 21:22:15 +0000
Message-ID: <445897.c3368547655@nixpkgs.nixlore.dev>
In-Reply-To: <445897@nixpkgs.nixlore.dev>
References: <445897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445897#issuecomment-3368547655
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-445897-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-445897-to-staging-25.05
git switch --create backport-445897-to-staging-25.05
git cherry-pick -x e205e2baf6853e90079a834c59430210e5dde4ef
```
