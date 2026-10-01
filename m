From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsoup_3: 3.6.6 -> 3.8.0
Date: Thu, 01 Oct 2026 22:23:21 +0000
Message-ID: <569023.c5941861883@nixpkgs.nixlore.dev>
In-Reply-To: <569023@nixpkgs.nixlore.dev>
References: <569023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569023#issuecomment-5941861883
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-569023-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-569023-to-staging-26.05
git switch --create backport-569023-to-staging-26.05
git cherry-pick -x 6e84cb11dd3fca86d0e53192b083f59aef555974
```
