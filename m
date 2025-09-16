From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplex-chat-desktop: 6.4.4 -> 6.4.5
Date: Tue, 16 Sep 2025 15:22:40 +0000
Message-ID: <441718.c3299269740@nixpkgs.nixlore.dev>
In-Reply-To: <441718@nixpkgs.nixlore.dev>
References: <441718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441718#issuecomment-3299269740
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-441718-to-release-25.05 origin/release-25.05
cd .worktree/backport-441718-to-release-25.05
git switch --create backport-441718-to-release-25.05
git cherry-pick -x 88c5e8e63d334a703b8867179088c9be8d8baa32
```
