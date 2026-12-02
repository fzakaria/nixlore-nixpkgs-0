From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat: 4.2.1.9-270601 -> 4.2.1.12-270604 (darwin)
Date: Wed, 02 Dec 2026 02:48:37 +0000
Message-ID: <596377.c7333220183@nixpkgs.nixlore.dev>
In-Reply-To: <596377@nixpkgs.nixlore.dev>
References: <596377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596377#issuecomment-7333220183
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-596377-to-release-26.11 origin/release-26.11
cd .worktree/backport-596377-to-release-26.11
git switch --create backport-596377-to-release-26.11
git cherry-pick -x a216505076e6e95c748efdf964e55f61570892d1
```
