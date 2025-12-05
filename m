From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xkbcomp: 1.4.7 -> 1.5.0 (security)
Date: Fri, 05 Dec 2025 13:59:30 +0000
Message-ID: <467766.c3617041328@nixpkgs.nixlore.dev>
In-Reply-To: <467766@nixpkgs.nixlore.dev>
References: <467766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467766#issuecomment-3617041328
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-467766-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-467766-to-staging-25.05
git switch --create backport-467766-to-staging-25.05
git cherry-pick -x c845fe82dadc2883c1a858e770293c1936dfc508
```
