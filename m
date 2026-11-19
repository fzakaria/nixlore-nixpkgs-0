From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediawiki: 1.46.2 -> 1.46.3
Date: Thu, 19 Nov 2026 22:43:10 +0000
Message-ID: <590630.c7024280544@nixpkgs.nixlore.dev>
In-Reply-To: <590630@nixpkgs.nixlore.dev>
References: <590630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590630#issuecomment-7024280544
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-590630-to-release-26.05 origin/release-26.05
cd .worktree/backport-590630-to-release-26.05
git switch --create backport-590630-to-release-26.05
git cherry-pick -x cb56c39b011839ae009ae78ff634e9d12db040e0
```
