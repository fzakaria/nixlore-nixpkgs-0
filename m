From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: {withPackage,rocq-core} should use coq from the scope
Date: Wed, 09 Sep 2026 08:44:34 +0000
Message-ID: <561336.c5599022052@nixpkgs.nixlore.dev>
In-Reply-To: <561336@nixpkgs.nixlore.dev>
References: <561336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561336#issuecomment-5599022052
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-561336-to-release-26.05 origin/release-26.05
cd .worktree/backport-561336-to-release-26.05
git switch --create backport-561336-to-release-26.05
git cherry-pick -x 3d94f6a0f3056fbad8c1c54c58338e1b4d8208dc
```
