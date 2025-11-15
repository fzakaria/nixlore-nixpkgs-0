From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appium-inspector: bump to electron_38
Date: Sat, 15 Nov 2025 19:26:03 +0000
Message-ID: <458571.c3536802273@nixpkgs.nixlore.dev>
In-Reply-To: <458571@nixpkgs.nixlore.dev>
References: <458571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458571#issuecomment-3536802273
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-458571-to-release-25.05 origin/release-25.05
cd .worktree/backport-458571-to-release-25.05
git switch --create backport-458571-to-release-25.05
git cherry-pick -x 8ac30023ea1926d93d7fa3969c8b55dec44fbdfe
```
