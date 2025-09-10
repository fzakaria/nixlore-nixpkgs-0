From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {electron-source.electron_38,electron_38-bin,electron-chromedriver_38}: init at 38.0.0
Date: Wed, 10 Sep 2025 09:17:01 +0000
Message-ID: <439990.c3274066010@nixpkgs.nixlore.dev>
In-Reply-To: <439990@nixpkgs.nixlore.dev>
References: <439990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439990#issuecomment-3274066010
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-439990-to-release-25.05 origin/release-25.05
cd .worktree/backport-439990-to-release-25.05
git switch --create backport-439990-to-release-25.05
git cherry-pick -x ccf4fe5b8449878b154aae7ec65f7f2f601453c2 d7024793b3a6b6a7b5c86b014a62785fb733ad76 5ec4ede6a6f5bc956de0f83fb70f5b9bcd619a2c 62d173f9c81debc92e341da29bf8a29e8b9ec28b
```
