From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scanservjs: use generic nodejs version
Date: Sun, 17 May 2026 18:28:26 +0000
Message-ID: <518019.c4472100882@nixpkgs.nixlore.dev>
In-Reply-To: <518019@nixpkgs.nixlore.dev>
References: <518019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518019#issuecomment-4472100882
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-518019-to-release-25.11 origin/release-25.11
cd .worktree/backport-518019-to-release-25.11
git switch --create backport-518019-to-release-25.11
git cherry-pick -x b5edec9e119fcd00c708abecae0243313945130f
```
