From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flare-signal: 0.18.1 -> 0.18.3
Date: Sun, 15 Feb 2026 16:01:53 +0000
Message-ID: <490559.c3904734316@nixpkgs.nixlore.dev>
In-Reply-To: <490559@nixpkgs.nixlore.dev>
References: <490559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490559#issuecomment-3904734316
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-490559-to-release-25.11 origin/release-25.11
cd .worktree/backport-490559-to-release-25.11
git switch --create backport-490559-to-release-25.11
git cherry-pick -x 6ce5b9040da15cc74871d8a18559b48874d60587
```
