From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openseachest: 25.05.1 -> 25.05.2
Date: Sat, 27 Sep 2025 03:39:25 +0000
Message-ID: <429691.c3341115732@nixpkgs.nixlore.dev>
In-Reply-To: <429691@nixpkgs.nixlore.dev>
References: <429691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429691#issuecomment-3341115732
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-429691-to-release-25.05 origin/release-25.05
cd .worktree/backport-429691-to-release-25.05
git switch --create backport-429691-to-release-25.05
git cherry-pick -x 25264280990933ad57c888eaa2b24d887a7c20d2
```
