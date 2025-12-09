From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] statix: add progrm_jarvis to maintainers
Date: Tue, 09 Dec 2025 01:59:12 +0000
Message-ID: <469055.c3629854195@nixpkgs.nixlore.dev>
In-Reply-To: <469055@nixpkgs.nixlore.dev>
References: <469055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469055#issuecomment-3629854195
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-469055-to-release-25.05 origin/release-25.05
cd .worktree/backport-469055-to-release-25.05
git switch --create backport-469055-to-release-25.05
git cherry-pick -x 1b0fe557b81355fa6cf3d8e2f89484080f253f5d c7bc3f06eecc1ed1034a437d11465b03ab9349fc 9ea6b19103996a6118ba547f1e6df559e35d0b69
```
