From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peertube: 7.2.3 -> 7.3.0
Date: Wed, 24 Sep 2025 18:54:23 +0000
Message-ID: <443185.c3330243733@nixpkgs.nixlore.dev>
In-Reply-To: <443185@nixpkgs.nixlore.dev>
References: <443185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443185#issuecomment-3330243733
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-443185-to-release-25.05 origin/release-25.05
cd .worktree/backport-443185-to-release-25.05
git switch --create backport-443185-to-release-25.05
git cherry-pick -x 9654acae0e32d642aa796e95519c95fa496aaf6d dcfd03a94f35d8949c8d8e3476f8b830e01d8b71
```
