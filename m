From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixosTests.syncthing-many-devices: fix
Date: Fri, 19 Dec 2025 17:59:33 +0000
Message-ID: <467122.c3676006275@nixpkgs.nixlore.dev>
In-Reply-To: <467122@nixpkgs.nixlore.dev>
References: <467122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467122#issuecomment-3676006275
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-467122-to-release-25.05 origin/release-25.05
cd .worktree/backport-467122-to-release-25.05
git switch --create backport-467122-to-release-25.05
git cherry-pick -x dd4269becd2b60c57b29e7ce2ecace2dc83c4073 6c857f20038d2ea8d7dd9eff5fa16feeabd3caab 97d5c7782dd3e8bf741d7a0dcf4fb001f3347cb4 8c7309198743ddaf55732d7c2c8f5343678a0545
```
