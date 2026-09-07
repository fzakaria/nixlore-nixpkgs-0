From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-bin-unwrapped: 155.0-1 -> 155.0.1-1
Date: Mon, 07 Sep 2026 09:53:18 +0000
Message-ID: <560736.c5568829484@nixpkgs.nixlore.dev>
In-Reply-To: <560736@nixpkgs.nixlore.dev>
References: <560736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560736#issuecomment-5568829484
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-560736-to-release-26.05 origin/release-26.05
cd .worktree/backport-560736-to-release-26.05
git switch --create backport-560736-to-release-26.05
git cherry-pick -x bbf8ee125917810b29f02002d704a344e3ec2d54
```
