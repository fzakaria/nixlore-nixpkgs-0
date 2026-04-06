From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.plugin-git: 0.3 -> 0.4
Date: Mon, 06 Apr 2026 10:16:48 +0000
Message-ID: <507092.c4191650939@nixpkgs.nixlore.dev>
In-Reply-To: <507092@nixpkgs.nixlore.dev>
References: <507092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507092#issuecomment-4191650939
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-507092-to-release-25.11 origin/release-25.11
cd .worktree/backport-507092-to-release-25.11
git switch --create backport-507092-to-release-25.11
git cherry-pick -x cc1d698b4b243ae9a6909fbd2a09c67481681fee
```
