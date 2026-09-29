From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb-connector-java: 3.5.7 -> 3.5.10
Date: Tue, 29 Sep 2026 06:48:30 +0000
Message-ID: <474360.c5885162702@nixpkgs.nixlore.dev>
In-Reply-To: <474360@nixpkgs.nixlore.dev>
References: <474360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474360#issuecomment-5885162702
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-474360-to-release-26.05 origin/release-26.05
cd .worktree/backport-474360-to-release-26.05
git switch --create backport-474360-to-release-26.05
git cherry-pick -x 671abf4122e5a38e225959cb8717e226ab1cb56d
```
