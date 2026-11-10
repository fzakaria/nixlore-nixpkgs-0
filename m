From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: 1.3.2 -> 1.4
Date: Tue, 10 Nov 2026 17:38:24 +0000
Message-ID: <583641.c6774581808@nixpkgs.nixlore.dev>
In-Reply-To: <583641@nixpkgs.nixlore.dev>
References: <583641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583641#issuecomment-6774581808
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-583641-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-583641-to-staging-26.05
git switch --create backport-583641-to-staging-26.05
git cherry-pick -x b49a8319d10bd2edab22b420d7ecb42c6b333dca
```
