From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplex-chat-desktop: 6.4.5 -> 6.4.6
Date: Fri, 10 Oct 2025 12:49:57 +0000
Message-ID: <450660.c3389917440@nixpkgs.nixlore.dev>
In-Reply-To: <450660@nixpkgs.nixlore.dev>
References: <450660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450660#issuecomment-3389917440
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-450660-to-release-25.05 origin/release-25.05
cd .worktree/backport-450660-to-release-25.05
git switch --create backport-450660-to-release-25.05
git cherry-pick -x 5d16ecbf0e9d587f51862826c981f90b9baf5e64
```
