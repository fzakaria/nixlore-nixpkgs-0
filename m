From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plexamp: 4.13.1 -> 4.13.2
Date: Thu, 07 May 2026 16:32:52 +0000
Message-ID: <517343.c4399026359@nixpkgs.nixlore.dev>
In-Reply-To: <517343@nixpkgs.nixlore.dev>
References: <517343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517343#issuecomment-4399026359
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-517343-to-release-25.11 origin/release-25.11
cd .worktree/backport-517343-to-release-25.11
git switch --create backport-517343-to-release-25.11
git cherry-pick -x 75ef85d2dbc0f9482f41629dda586380fa4173b8
```
