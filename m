From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode: 1.104.3 -> 1.105.0
Date: Sat, 11 Oct 2025 11:41:38 +0000
Message-ID: <450756.c3393229918@nixpkgs.nixlore.dev>
In-Reply-To: <450756@nixpkgs.nixlore.dev>
References: <450756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450756#issuecomment-3393229918
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-450756-to-release-25.05 origin/release-25.05
cd .worktree/backport-450756-to-release-25.05
git switch --create backport-450756-to-release-25.05
git cherry-pick -x caffd6a9bbc687aa793aff9961ed5c14ac8b81de ab4cb5fdf6659bd6c7e333e77f23f80b3054fbc6 2d78f5d8f6bab41cef9e40e91cf529ff29c50ebc
```
