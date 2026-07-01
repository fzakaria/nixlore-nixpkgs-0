From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] publicsuffix-list: 0-unstable-2026-05-13 -> 0-unstable-2026-06-24
Date: Wed, 01 Jul 2026 07:45:13 +0000
Message-ID: <537303.c4851616871@nixpkgs.nixlore.dev>
In-Reply-To: <537303@nixpkgs.nixlore.dev>
References: <537303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537303#issuecomment-4851616871
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-537303-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-537303-to-staging-25.11
git switch --create backport-537303-to-staging-25.11
git cherry-pick -x b7b9f65c486108453f26e48de473a154558c8a6d
```
