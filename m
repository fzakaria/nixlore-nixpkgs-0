From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.104.2 -> 1.104.3
Date: Sat, 11 Oct 2025 11:40:57 +0000
Message-ID: <449028.c3393229510@nixpkgs.nixlore.dev>
In-Reply-To: <449028@nixpkgs.nixlore.dev>
References: <449028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449028#issuecomment-3393229510
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-449028-to-release-25.05 origin/release-25.05
cd .worktree/backport-449028-to-release-25.05
git switch --create backport-449028-to-release-25.05
git cherry-pick -x 2d30849bbdb000d2a7469e98f54de403e37361c0
```
