From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] citrix_workspace: 25.05 -> 25.08.10
Date: Sat, 10 Jan 2026 11:28:34 +0000
Message-ID: <464965.c3732487696@nixpkgs.nixlore.dev>
In-Reply-To: <464965@nixpkgs.nixlore.dev>
References: <464965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464965#issuecomment-3732487696
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-464965-to-release-25.11 origin/release-25.11
cd .worktree/backport-464965-to-release-25.11
git switch --create backport-464965-to-release-25.11
git cherry-pick -x 919bcf965c06626dfb66415bc0e3292806bb9bf7 94e0074d9d7b995f1895b2af121735badc27cf6a 4547216587058d33aaec646e66fa9e5a5d6c9de9 08d273674d6beade9a4d1ae33dbec44c12b42b2e cd9fd1e48077b95ad8232f1d61db076b2fd8a2a6 1ab621eb6d614a37ff04ab3847d0d3913b060484 37ead022cdfbafda63dbe08a9b851ff5c6f229db 090fb8a52ea22f3f6b77c62fe036135aab61de31
```
