From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mistral-vibe: 3.0.2 -> 3.0.4
Date: Thu, 05 Nov 2026 23:51:50 +0000
Message-ID: <581376.c6672643779@nixpkgs.nixlore.dev>
In-Reply-To: <581376@nixpkgs.nixlore.dev>
References: <581376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581376#issuecomment-6672643779
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-581376-to-release-26.05 origin/release-26.05
cd .worktree/backport-581376-to-release-26.05
git switch --create backport-581376-to-release-26.05
git cherry-pick -x 77571904ad99d7f4738cd4deb3c48cb71e0f7a86 681bbb99b7c616186473670d33e3e388de775644 2bf90ea569f6ea36545365dabaa3fd5add6137b9
```
