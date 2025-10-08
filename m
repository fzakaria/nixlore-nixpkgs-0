From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_24: 1.24.7 -> 1.24.8
Date: Wed, 08 Oct 2025 07:13:02 +0000
Message-ID: <449723.c3380070843@nixpkgs.nixlore.dev>
In-Reply-To: <449723@nixpkgs.nixlore.dev>
References: <449723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449723#issuecomment-3380070843
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-449723-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-449723-to-staging-25.05
git switch --create backport-449723-to-staging-25.05
git cherry-pick -x d100301784475821325b6cec09ecae5a69f56cb1
```
