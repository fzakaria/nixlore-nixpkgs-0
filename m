From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blocky: build time config checking, finalAttrs, add kuflierl as maintainer
Date: Mon, 02 Feb 2026 18:19:51 +0000
Message-ID: <480908.c3836898045@nixpkgs.nixlore.dev>
In-Reply-To: <480908@nixpkgs.nixlore.dev>
References: <480908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480908#issuecomment-3836898045
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-480908-to-release-25.11 origin/release-25.11
cd .worktree/backport-480908-to-release-25.11
git switch --create backport-480908-to-release-25.11
git cherry-pick -x 18d0e0cfd3b5e41ba973361e001118b829c434e4 bf3594baabfef1dbbed534cd34c9c3bf8e8c51fb f92ea7cf54d3abae4e92e3f8bd8ed109fd8bccc5
```
