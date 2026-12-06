From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kryoptic: vendor Cargo.lock and regenerate it in updateScript
Date: Sun, 06 Dec 2026 20:33:33 +0000
Message-ID: <598196.c7464459473@nixpkgs.nixlore.dev>
In-Reply-To: <598196@nixpkgs.nixlore.dev>
References: <598196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598196#issuecomment-7464459473
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-598196-to-release-26.05 origin/release-26.05
cd .worktree/backport-598196-to-release-26.05
git switch --create backport-598196-to-release-26.05
git cherry-pick -x 5179cd3c6535b9e6b1f456d42da28e9659d2b6a2
```
