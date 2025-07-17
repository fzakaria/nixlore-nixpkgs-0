From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: 11.0.3 -> 12.0.0
Date: Thu, 17 Jul 2025 17:37:58 +0000
Message-ID: <426131.c3084898928@nixpkgs.nixlore.dev>
In-Reply-To: <426131@nixpkgs.nixlore.dev>
References: <426131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426131#issuecomment-3084898928
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-426131-to-release-25.05 origin/release-25.05
cd .worktree/backport-426131-to-release-25.05
git switch --create backport-426131-to-release-25.05
git cherry-pick -x 21e98fc8a9087aaba3d6dd864e509e698915d62a
```
