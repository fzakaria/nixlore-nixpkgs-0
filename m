From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron_44: init at 44.0.0
Date: Wed, 09 Sep 2026 12:28:18 +0000
Message-ID: <556809.c5601826310@nixpkgs.nixlore.dev>
In-Reply-To: <556809@nixpkgs.nixlore.dev>
References: <556809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556809#issuecomment-5601826310
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-556809-to-release-26.05 origin/release-26.05
cd .worktree/backport-556809-to-release-26.05
git switch --create backport-556809-to-release-26.05
git cherry-pick -x fbc9efcbf2a286131bcf0ae42a69b5d0f34d9b0c 917df5369ef1acecdec0784918f1d99b1557e858 22e55955b4092b8470543f9625cad71360b9b49c 685c6e5e5b36c2a6650bdeaa53b2c3119d390634 69bdb34679702f77db1e5876f5b14083a6c348bb
```
