From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-explorer: refactor
Date: Fri, 15 May 2026 19:36:00 +0000
Message-ID: <515540.c4462838999@nixpkgs.nixlore.dev>
In-Reply-To: <515540@nixpkgs.nixlore.dev>
References: <515540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515540#issuecomment-4462838999
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-515540-to-release-25.11 origin/release-25.11
cd .worktree/backport-515540-to-release-25.11
git switch --create backport-515540-to-release-25.11
git cherry-pick -x 33fbbdb04f4b7f571f29c0471035758fdd2d31aa
```
