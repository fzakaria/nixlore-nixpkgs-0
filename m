From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exim: 4.99.1 -> 4.99.2
Date: Fri, 01 May 2026 12:58:43 +0000
Message-ID: <514915.c4359373132@nixpkgs.nixlore.dev>
In-Reply-To: <514915@nixpkgs.nixlore.dev>
References: <514915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514915#issuecomment-4359373132
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-514915-to-release-25.11 origin/release-25.11
cd .worktree/backport-514915-to-release-25.11
git switch --create backport-514915-to-release-25.11
git cherry-pick -x b3a331ef7bbda09aeb61ea2d6c0652fce2e1134e
```
