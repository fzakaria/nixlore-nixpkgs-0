From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xournalpp: move to by-name/, add update script, 1.2.9 -> 1.2.10
Date: Sun, 14 Dec 2025 17:32:50 +0000
Message-ID: <468704.c3651733342@nixpkgs.nixlore.dev>
In-Reply-To: <468704@nixpkgs.nixlore.dev>
References: <468704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468704#issuecomment-3651733342
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-468704-to-release-25.11 origin/release-25.11
cd .worktree/backport-468704-to-release-25.11
git switch --create backport-468704-to-release-25.11
git cherry-pick -x a732d1503a93d655758d033cd6c893e3bfb9bde9 ca40c960a8fd9cb3e689f51b8defc5bb7bc7573a 4a52646221a27cb574ff6049a2b317655908da52
```
