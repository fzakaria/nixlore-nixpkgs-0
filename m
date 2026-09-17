From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lubelogger: 1.7.1 -> 1.7.2
Date: Thu, 17 Sep 2026 11:58:17 +0000
Message-ID: <562542.c5713960487@nixpkgs.nixlore.dev>
In-Reply-To: <562542@nixpkgs.nixlore.dev>
References: <562542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562542#issuecomment-5713960487
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-562542-to-release-26.05 origin/release-26.05
cd .worktree/backport-562542-to-release-26.05
git switch --create backport-562542-to-release-26.05
git cherry-pick -x d9cd4db5eb9e6839e86fd56cc26df913c08acb52
```
