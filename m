From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 19.0.0 -> 19.2.0
Date: Thu, 23 Jul 2026 10:18:50 +0000
Message-ID: <541469.c5057271612@nixpkgs.nixlore.dev>
In-Reply-To: <541469@nixpkgs.nixlore.dev>
References: <541469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541469#issuecomment-5057271612
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-541469-to-release-26.05 origin/release-26.05
cd .worktree/backport-541469-to-release-26.05
git switch --create backport-541469-to-release-26.05
git cherry-pick -x 72c659e45032533aed2ad6b7081aaff98f7ac848
```
