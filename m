From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] weblate: 5.14.3 -> 5.15.1, python3Packages.translate-toolkit: 3.16.1 -> 3.17.5, python3Packages.(unicode-segmentation-rs|pyaskalono): init
Date: Tue, 30 Dec 2025 12:40:11 +0000
Message-ID: <474309.c3699236247@nixpkgs.nixlore.dev>
In-Reply-To: <474309@nixpkgs.nixlore.dev>
References: <474309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474309#issuecomment-3699236247
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-474309-to-release-25.11 origin/release-25.11
cd .worktree/backport-474309-to-release-25.11
git switch --create backport-474309-to-release-25.11
git cherry-pick -x e578418f693389e9e43e48f91fa1297ba58adf4c d1909c63c3ff39a68321bd2c1de5b9874ea9708c 969b4c2320233f5c363160f440e625e2d0a2a770 9041a48e8b6563cd302626558304ac60e901e9fb
```
