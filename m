From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garnet: 1.0.81 -> 1.0.82
Date: Wed, 20 Aug 2025 19:00:10 +0000
Message-ID: <435177.c3207670303@nixpkgs.nixlore.dev>
In-Reply-To: <435177@nixpkgs.nixlore.dev>
References: <435177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435177#issuecomment-3207670303
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-435177-to-release-25.05 origin/release-25.05
cd .worktree/backport-435177-to-release-25.05
git switch --create backport-435177-to-release-25.05
git cherry-pick -x e9647db1cef6c0baa54716ee746fbfdbced352cc
```
