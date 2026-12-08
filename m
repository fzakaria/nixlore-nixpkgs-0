From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nezha: 2.6.1 -> 2.7.0
Date: Tue, 08 Dec 2026 14:19:12 +0000
Message-ID: <591963.c7519834066@nixpkgs.nixlore.dev>
In-Reply-To: <591963@nixpkgs.nixlore.dev>
References: <591963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591963#issuecomment-7519834066
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-591963-to-release-26.11 origin/release-26.11
cd .worktree/backport-591963-to-release-26.11
git switch --create backport-591963-to-release-26.11
git cherry-pick -x a95cea7aeac099fa7a86a37643fd5d6f55558ab2
```
