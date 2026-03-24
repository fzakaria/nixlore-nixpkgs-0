From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_24: 24.14.0 -> 24.14.1
Date: Tue, 24 Mar 2026 21:44:43 +0000
Message-ID: <503153.c4121607862@nixpkgs.nixlore.dev>
In-Reply-To: <503153@nixpkgs.nixlore.dev>
References: <503153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503153#issuecomment-4121607862
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-503153-to-release-25.11 origin/release-25.11
cd .worktree/backport-503153-to-release-25.11
git switch --create backport-503153-to-release-25.11
git cherry-pick -x fd9c81c6a385c80c5d4b74ed0eb463eeccf501c4
```
