From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simdjson: 4.6.8 -> 4.6.11
Date: Mon, 05 Oct 2026 15:42:07 +0000
Message-ID: <563649.c5997851399@nixpkgs.nixlore.dev>
In-Reply-To: <563649@nixpkgs.nixlore.dev>
References: <563649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563649#issuecomment-5997851399
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-563649-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-563649-to-staging-26.05
git switch --create backport-563649-to-staging-26.05
git cherry-pick -x 805abd6d513d1db347824f67ea49c420d7358d0d
```
