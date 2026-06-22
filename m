From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: 1.0.141 -> 1.0.143
Date: Mon, 22 Jun 2026 10:49:55 +0000
Message-ID: <533616.c4767484829@nixpkgs.nixlore.dev>
In-Reply-To: <533616@nixpkgs.nixlore.dev>
References: <533616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533616#issuecomment-4767484829
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-533616-to-release-25.11 origin/release-25.11
cd .worktree/backport-533616-to-release-25.11
git switch --create backport-533616-to-release-25.11
git cherry-pick -x 4f71495cda64a70e8110aa65e960b8c801eb4ce0
```
