From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpstan: 2.1.37 -> 2.1.38
Date: Wed, 04 Feb 2026 09:52:55 +0000
Message-ID: <486867.c3846429594@nixpkgs.nixlore.dev>
In-Reply-To: <486867@nixpkgs.nixlore.dev>
References: <486867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486867#issuecomment-3846429594
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-486867-to-release-25.11 origin/release-25.11
cd .worktree/backport-486867-to-release-25.11
git switch --create backport-486867-to-release-25.11
git cherry-pick -x 722c98687bf121a91b7990ea79fc31e185e5f4ad
```
