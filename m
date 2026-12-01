From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2026-12-01
Date: Tue, 01 Dec 2026 06:49:31 +0000
Message-ID: <595950.c7303322822@nixpkgs.nixlore.dev>
In-Reply-To: <595950@nixpkgs.nixlore.dev>
References: <595950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595950#issuecomment-7303322822
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-595950-to-release-26.05 origin/release-26.05
cd .worktree/backport-595950-to-release-26.05
git switch --create backport-595950-to-release-26.05
git cherry-pick -x 562f1308845bb1914333d7e1d7bc5f370dad2897 a77c74ea39bc05f7f085a3b2674ecab077c2b4b4
```
