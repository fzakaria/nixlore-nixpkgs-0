From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adminneo: 5.8.0 -> 5.9.1
Date: Fri, 20 Nov 2026 21:20:29 +0000
Message-ID: <583493.c7050901842@nixpkgs.nixlore.dev>
In-Reply-To: <583493@nixpkgs.nixlore.dev>
References: <583493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583493#issuecomment-7050901842
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-583493-to-release-26.05 origin/release-26.05
cd .worktree/backport-583493-to-release-26.05
git switch --create backport-583493-to-release-26.05
git cherry-pick -x 19526ac6abe0e05f2ecf28f927c30356db7c6a61
```
