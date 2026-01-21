From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: remove obsolete hack
Date: Wed, 21 Jan 2026 15:34:31 +0000
Message-ID: <482310.c3778900072@nixpkgs.nixlore.dev>
In-Reply-To: <482310@nixpkgs.nixlore.dev>
References: <482310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482310#issuecomment-3778900072
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-482310-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-482310-to-staging-25.11
git switch --create backport-482310-to-staging-25.11
git cherry-pick -x 5d4365c7a52756cb4776bc894f7c195818bd89a8
```
