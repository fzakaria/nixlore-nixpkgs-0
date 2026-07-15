From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf-zsh-plugin: 1.0.0-unstable-2026-06-30 -> 1.0.0-unstable-2026-07-09
Date: Wed, 15 Jul 2026 02:39:39 +0000
Message-ID: <541943.c4976321205@nixpkgs.nixlore.dev>
In-Reply-To: <541943@nixpkgs.nixlore.dev>
References: <541943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541943#issuecomment-4976321205
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-541943-to-release-26.05 origin/release-26.05
cd .worktree/backport-541943-to-release-26.05
git switch --create backport-541943-to-release-26.05
git cherry-pick -x 1cb8890b45b4cde05015a45daa04c11d8b1ce407
```
