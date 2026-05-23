From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.20.22 -> 9.20.23
Date: Sat, 23 May 2026 12:19:12 +0000
Message-ID: <522600.c4525320356@nixpkgs.nixlore.dev>
In-Reply-To: <522600@nixpkgs.nixlore.dev>
References: <522600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522600#issuecomment-4525320356
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-522600-to-release-25.11 origin/release-25.11
cd .worktree/backport-522600-to-release-25.11
git switch --create backport-522600-to-release-25.11
git cherry-pick -x 7d0f6bc2125668435dee53730ac2f067fce5494b
```
