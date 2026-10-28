From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ghostty{,-bin}: 1.3.1 -> 1.4.0
Date: Wed, 28 Oct 2026 18:31:50 +0000
Message-ID: <579717.c6477318404@nixpkgs.nixlore.dev>
In-Reply-To: <579717@nixpkgs.nixlore.dev>
References: <579717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579717#issuecomment-6477318404
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-579717-to-release-26.05 origin/release-26.05
cd .worktree/backport-579717-to-release-26.05
git switch --create backport-579717-to-release-26.05
git cherry-pick -x 53989381a3603d4c724187448f8377130e0c6717 1e7c32be679206bee7f4ae90f54e8c16b924a4ac 539f911780217ea2a8f694271b68e2e2aae9c7cc b5dcd1400bc6214da100d70195abebc61ade3ac7
```
