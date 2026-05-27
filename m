From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaec: 1.1.6 -> 1.1.7
Date: Wed, 27 May 2026 00:11:28 +0000
Message-ID: <522876.c4550105729@nixpkgs.nixlore.dev>
In-Reply-To: <522876@nixpkgs.nixlore.dev>
References: <522876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522876#issuecomment-4550105729
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-522876-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-522876-to-staging-25.11
git switch --create backport-522876-to-staging-25.11
git cherry-pick -x 6a792a71bfd22611ad167767298bee9244d5c339
```
