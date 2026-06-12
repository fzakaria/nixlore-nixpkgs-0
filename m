From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiohttp: 3.13.5 -> 3.14.0
Date: Fri, 12 Jun 2026 18:43:32 +0000
Message-ID: <526853.c4694230050@nixpkgs.nixlore.dev>
In-Reply-To: <526853@nixpkgs.nixlore.dev>
References: <526853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526853#issuecomment-4694230050
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-526853-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-526853-to-staging-25.11
git switch --create backport-526853-to-staging-25.11
git cherry-pick -x 783b53f760b46e44e1cf98dd94018566030b67c2 a5069b2b356a49d168890e5a25417a068f9ed7e5
```
