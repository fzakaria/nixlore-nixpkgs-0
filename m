From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: 3.6 -> 3.6a
Date: Sun, 07 Dec 2025 14:24:09 +0000
Message-ID: <468021.c3622210800@nixpkgs.nixlore.dev>
In-Reply-To: <468021@nixpkgs.nixlore.dev>
References: <468021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468021#issuecomment-3622210800
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-468021-to-release-25.11 origin/release-25.11
cd .worktree/backport-468021-to-release-25.11
git switch --create backport-468021-to-release-25.11
git cherry-pick -x 08b924bd0d21bcbf1b05a7afb6222210e6a025fd
```
