From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bookstack: 25.12.1 -> 25.12.3
Date: Mon, 02 Feb 2026 09:17:23 +0000
Message-ID: <485370.c3833915275@nixpkgs.nixlore.dev>
In-Reply-To: <485370@nixpkgs.nixlore.dev>
References: <485370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485370#issuecomment-3833915275
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-485370-to-release-25.11 origin/release-25.11
cd .worktree/backport-485370-to-release-25.11
git switch --create backport-485370-to-release-25.11
git cherry-pick -x 0aa26a505857e82cf9a917752243ff179b5d2392
```
