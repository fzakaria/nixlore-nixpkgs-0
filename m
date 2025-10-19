From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgit2: fix heap buffer overflow in SSH custom credential handling
Date: Sun, 19 Oct 2025 14:45:24 +0000
Message-ID: <452376.c3419721804@nixpkgs.nixlore.dev>
In-Reply-To: <452376@nixpkgs.nixlore.dev>
References: <452376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452376#issuecomment-3419721804
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-452376-to-release-25.05 origin/release-25.05
cd .worktree/backport-452376-to-release-25.05
git switch --create backport-452376-to-release-25.05
git cherry-pick -x 927bee3692602d23b1c3c384a6c96237947ec7ba f7b37bf885e475d0ceab580ee9e5b5c7f3c84f14
```
