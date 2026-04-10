From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-{web,desktop}: 1.12.10 -> 1.12.14
Date: Fri, 10 Apr 2026 09:03:16 +0000
Message-ID: <504814.c4222403911@nixpkgs.nixlore.dev>
In-Reply-To: <504814@nixpkgs.nixlore.dev>
References: <504814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504814#issuecomment-4222403911
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-504814-to-release-25.11 origin/release-25.11
cd .worktree/backport-504814-to-release-25.11
git switch --create backport-504814-to-release-25.11
git cherry-pick -x 5d7966d3d48c6dd90a3ff78c7f997836b3337fe3
```
