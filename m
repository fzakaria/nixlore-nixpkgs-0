From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sub-store: 2.22.26 -> 2.42.3
Date: Wed, 14 Oct 2026 07:49:34 +0000
Message-ID: <573913.c6163565594@nixpkgs.nixlore.dev>
In-Reply-To: <573913@nixpkgs.nixlore.dev>
References: <573913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573913#issuecomment-6163565594
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-573913-to-release-26.05 origin/release-26.05
cd .worktree/backport-573913-to-release-26.05
git switch --create backport-573913-to-release-26.05
git cherry-pick -x 253184ffae8f232ae3c3a2eaaba2fc831337ddcd
```
