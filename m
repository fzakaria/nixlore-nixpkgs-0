From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheKafka_4_1: 4.1.1 -> 4.1.2
Date: Fri, 24 Apr 2026 04:53:28 +0000
Message-ID: <512332.c4310718252@nixpkgs.nixlore.dev>
In-Reply-To: <512332@nixpkgs.nixlore.dev>
References: <512332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512332#issuecomment-4310718252
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-512332-to-release-25.11 origin/release-25.11
cd .worktree/backport-512332-to-release-25.11
git switch --create backport-512332-to-release-25.11
git cherry-pick -x 57084a1d6fcff288821a667320bc599e529f099f
```
