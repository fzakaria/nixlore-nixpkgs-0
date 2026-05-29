From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] publicsuffix-list: 0-unstable-2026-03-26 -> 0-unstable-2026-05-13
Date: Fri, 29 May 2026 12:47:19 +0000
Message-ID: <515549.c4575186070@nixpkgs.nixlore.dev>
In-Reply-To: <515549@nixpkgs.nixlore.dev>
References: <515549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515549#issuecomment-4575186070
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-515549-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-515549-to-staging-25.11
git switch --create backport-515549-to-staging-25.11
git cherry-pick -x 963f597bc3ffcf2c03004e6df66537a0741b5036
```
