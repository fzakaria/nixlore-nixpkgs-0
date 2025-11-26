From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intelephense: 1.14.4 -> 1.16.1
Date: Wed, 26 Nov 2025 02:58:06 +0000
Message-ID: <463918.c3578728326@nixpkgs.nixlore.dev>
In-Reply-To: <463918@nixpkgs.nixlore.dev>
References: <463918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463918#issuecomment-3578728326
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-463918-to-release-25.05 origin/release-25.05
cd .worktree/backport-463918-to-release-25.05
git switch --create backport-463918-to-release-25.05
git cherry-pick -x 5b00d2d6b262ab0353991fa37c182178ff7c95d0
```
