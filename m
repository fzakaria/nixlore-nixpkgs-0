From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krb5: 1.22.1 -> 1.22.2
Date: Fri, 05 Jun 2026 11:33:58 +0000
Message-ID: <526827.c4631197018@nixpkgs.nixlore.dev>
In-Reply-To: <526827@nixpkgs.nixlore.dev>
References: <526827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526827#issuecomment-4631197018
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-526827-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-526827-to-staging-25.11
git switch --create backport-526827-to-staging-25.11
git cherry-pick -x 5a913250424c829e00c300968eefb71f5865d852 a42608a7a8c0d84c9ef80ab8acb05507052e6bbb
```
