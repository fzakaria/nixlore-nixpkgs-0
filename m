From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] foundationdb: fix build, 7.3.42 -> 7.3.68
Date: Wed, 24 Dec 2025 05:00:01 +0000
Message-ID: <469534.c3688686082@nixpkgs.nixlore.dev>
In-Reply-To: <469534@nixpkgs.nixlore.dev>
References: <469534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469534#issuecomment-3688686082
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-469534-to-release-25.11 origin/release-25.11
cd .worktree/backport-469534-to-release-25.11
git switch --create backport-469534-to-release-25.11
git cherry-pick -x 9acdb8892172f85f7bc40886122d54a20124355b c2645bc8a1f996ca7acaf4f4f4f8aea4d23f8917 7d831bec51b321f7d875abfcb3440716b909c746 05a0e8615c7597919b9560d9545ae7f48cd9e136
```
