From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] teams/radicle: init
Date: Mon, 30 Mar 2026 18:03:14 +0000
Message-ID: <503028.c4157045349@nixpkgs.nixlore.dev>
In-Reply-To: <503028@nixpkgs.nixlore.dev>
References: <503028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503028#issuecomment-4157045349
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-503028-to-release-25.11 origin/release-25.11
cd .worktree/backport-503028-to-release-25.11
git switch --create backport-503028-to-release-25.11
git cherry-pick -x 0f1494af7f5d5ec076e75450f3d3e2f95b3a7549 dcb8521ca855c047628e8ad34b8a2823e211947e b7851ae664e2a8662cd37d550c5e0b82b285e509 ea0487d1ec5f61c94bc0892834a6395e3175b5f4 ad7bed1c6ebce168431b6cc9ab7ae0b03b37ae19 012acc31f96a36aca3807c61b5131833abf28296 f24b2190dd9aae8bec4d0b3138d1d87916df1fb9 f94361f7371c3f03a6c74baced68b82cdbf89e4f 1b3d212d4a8b8ee2bc4c8b65b61e7054a9bd61f9 9e715a494c3d0d982f5646b5934c721236666915 a03e3a391baa7afbe61c6710af924c4b41f55fe9 03b0dea5b0b9f8840d78e2adccf6a58da4d22e82 970a3308f078bc911e6b344702be012fb0363ed0 6422f90ca9ba54a4e6be1439f117a050435ab40f 6d380de67b4422a9a1bb1780ff56eea6c12385de
```
