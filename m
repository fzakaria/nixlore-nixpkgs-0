From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skopeo: 1.21.0 -> 1.22.0
Date: Wed, 18 Feb 2026 21:00:41 +0000
Message-ID: <489673.c3923194677@nixpkgs.nixlore.dev>
In-Reply-To: <489673@nixpkgs.nixlore.dev>
References: <489673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489673#issuecomment-3923194677
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-489673-to-release-25.11 origin/release-25.11
cd .worktree/backport-489673-to-release-25.11
git switch --create backport-489673-to-release-25.11
git cherry-pick -x 429eb93ff7279e2cb47146c5f09047b95ef75946
```
