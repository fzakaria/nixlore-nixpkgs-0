From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gajim:_2.4.3_=E2=86=92_2.4.4?=
Date: Thu, 05 Mar 2026 12:07:13 +0000
Message-ID: <496707.c4004600563@nixpkgs.nixlore.dev>
In-Reply-To: <496707@nixpkgs.nixlore.dev>
References: <496707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496707#issuecomment-4004600563
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-496707-to-release-25.11 origin/release-25.11
cd .worktree/backport-496707-to-release-25.11
git switch --create backport-496707-to-release-25.11
git cherry-pick -x 47f06ad4aaaab3cf6439cc3170ede4fc6d951ff2 6ab0d534bcceda9a14f685ec0ea18d50c79fc90c
```
