From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capstone: 5.0.6 -> 5.0.7
Date: Sat, 14 Feb 2026 22:16:29 +0000
Message-ID: <488931.c3902652030@nixpkgs.nixlore.dev>
In-Reply-To: <488931@nixpkgs.nixlore.dev>
References: <488931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488931#issuecomment-3902652030
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-488931-to-release-25.11 origin/release-25.11
cd .worktree/backport-488931-to-release-25.11
git switch --create backport-488931-to-release-25.11
git cherry-pick -x c12ba2de5b7ee4212cc0826c4d8ad4ae20afea29
```
