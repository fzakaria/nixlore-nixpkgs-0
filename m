From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubihsm-shell: 2.7.0 -> 2.7.1
Date: Mon, 09 Mar 2026 08:05:59 +0000
Message-ID: <485849.c4021895044@nixpkgs.nixlore.dev>
In-Reply-To: <485849@nixpkgs.nixlore.dev>
References: <485849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485849#issuecomment-4021895044
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-485849-to-release-25.11 origin/release-25.11
cd .worktree/backport-485849-to-release-25.11
git switch --create backport-485849-to-release-25.11
git cherry-pick -x 0f2dbdd3282364f20420bd468551f2c443b3d849
```
