From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libraw: 0.22.0 -> 0.22.1
Date: Thu, 23 Apr 2026 03:51:34 +0000
Message-ID: <509738.c4301611609@nixpkgs.nixlore.dev>
In-Reply-To: <509738@nixpkgs.nixlore.dev>
References: <509738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509738#issuecomment-4301611609
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-509738-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-509738-to-staging-25.11
git switch --create backport-509738-to-staging-25.11
git cherry-pick -x e2bbe4ff80b0b4511db7a90a9cd54cad26ea6334
```
