From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltachat-desktop: 2.25.3 -> 2.33.0
Date: Wed, 31 Dec 2025 10:24:45 +0000
Message-ID: <469712.c3701924685@nixpkgs.nixlore.dev>
In-Reply-To: <469712@nixpkgs.nixlore.dev>
References: <469712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469712#issuecomment-3701924685
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-469712-to-release-25.11 origin/release-25.11
cd .worktree/backport-469712-to-release-25.11
git switch --create backport-469712-to-release-25.11
git cherry-pick -x 319fac74eb2b09fa28d5b5fa7abd608852a7f794
```
