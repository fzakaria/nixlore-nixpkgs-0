From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gccgo: fix build from minimal-bootstrap.gnugrep-static
Date: Mon, 15 Jun 2026 06:24:24 +0000
Message-ID: <531305.c4705136433@nixpkgs.nixlore.dev>
In-Reply-To: <531305@nixpkgs.nixlore.dev>
References: <531305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531305#issuecomment-4705136433
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-531305-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-531305-to-staging-26.05
git switch --create backport-531305-to-staging-26.05
git cherry-pick -x 23eb9d22438eb163f258eaae9f2f9a32f7659eba
```
