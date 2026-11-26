From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argc: 1.24.0 -> 1.25.0
Date: Thu, 26 Nov 2026 11:47:55 +0000
Message-ID: <591231.c7191179409@nixpkgs.nixlore.dev>
In-Reply-To: <591231@nixpkgs.nixlore.dev>
References: <591231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591231#issuecomment-7191179409
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-591231-to-release-26.05 origin/release-26.05
cd .worktree/backport-591231-to-release-26.05
git switch --create backport-591231-to-release-26.05
git cherry-pick -x 15d2108cc02ed94480524283b1a4139eb78f4244
```
