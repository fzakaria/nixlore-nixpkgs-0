From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: fix build with newer nodejs versions by bumping yauzl
Date: Mon, 29 Jun 2026 15:07:42 +0000
Message-ID: <536292.c4834036878@nixpkgs.nixlore.dev>
In-Reply-To: <536292@nixpkgs.nixlore.dev>
References: <536292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536292#issuecomment-4834036878
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-536292-to-release-26.05 origin/release-26.05
cd .worktree/backport-536292-to-release-26.05
git switch --create backport-536292-to-release-26.05
git cherry-pick -x 9dfdb4e842b5da95eb5edd4662561ca49245ec32 b118fdca18955507611b70fdcf4d55a585fd4cbb aaebc6348141458de502eb791ad54974a7fc100c f99775d84ca7bc35e42577ff43bdfc352777accf cc17817b3010bad5569a763ee2f0bf3c370710c5 c7386cb78434dc08ab4c83c662be0b484fd89f4c 1c251ef4b8a26438852ebd55bfb5b080926f7e69 6308382b893ab84c7736904420b19c00802698cc
```
