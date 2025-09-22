From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron_35-bin: mark as insecure because it's EOL; electron-source.electron_35: remove as it's EOL
Date: Mon, 22 Sep 2025 04:43:46 +0000
Message-ID: <442413.c3316748737@nixpkgs.nixlore.dev>
In-Reply-To: <442413@nixpkgs.nixlore.dev>
References: <442413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442413#issuecomment-3316748737
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-442413-to-release-25.05 origin/release-25.05
cd .worktree/backport-442413-to-release-25.05
git switch --create backport-442413-to-release-25.05
git cherry-pick -x f4f73f206e8a198a69f1ba5b3a8be05a1adafed2 b67464cfb67bc88be9a8b627b1f0ab22618746fa
```
