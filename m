From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sops: 3.11.0 -> 3.12.0
Date: Sat, 21 Feb 2026 20:27:01 +0000
Message-ID: <492592.c3939386566@nixpkgs.nixlore.dev>
In-Reply-To: <492592@nixpkgs.nixlore.dev>
References: <492592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492592#issuecomment-3939386566
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-492592-to-release-25.11 origin/release-25.11
cd .worktree/backport-492592-to-release-25.11
git switch --create backport-492592-to-release-25.11
git cherry-pick -x 3f427faa632f62446378042e1baabb3731be3fe3
```
