From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: 6.18 -> 6.19
Date: Fri, 13 Feb 2026 11:57:14 +0000
Message-ID: <489546.c3896798389@nixpkgs.nixlore.dev>
In-Reply-To: <489546@nixpkgs.nixlore.dev>
References: <489546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489546#issuecomment-3896798389
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-489546-to-release-25.11 origin/release-25.11
cd .worktree/backport-489546-to-release-25.11
git switch --create backport-489546-to-release-25.11
git cherry-pick -x 030ba3ca5fc683fda1f9db6235a6277a5a8408a7
```
