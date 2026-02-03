From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django_4: 4.2.27 -> 4.2.28
Date: Tue, 03 Feb 2026 21:41:55 +0000
Message-ID: <486607.c3843826445@nixpkgs.nixlore.dev>
In-Reply-To: <486607@nixpkgs.nixlore.dev>
References: <486607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486607#issuecomment-3843826445
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-486607-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-486607-to-staging-25.11
git switch --create backport-486607-to-staging-25.11
git cherry-pick -x 154cebd52aaddd791c4ab34186f02746419d7476
```
