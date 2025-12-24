From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: 4.2.0 -> 4.2.2
Date: Wed, 24 Dec 2025 10:30:16 +0000
Message-ID: <469900.c3689375866@nixpkgs.nixlore.dev>
In-Reply-To: <469900@nixpkgs.nixlore.dev>
References: <469900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469900#issuecomment-3689375866
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-469900-to-release-25.11 origin/release-25.11
cd .worktree/backport-469900-to-release-25.11
git switch --create backport-469900-to-release-25.11
git cherry-pick -x 395eff3e311b36fd1bd784d072e0f024deb6b2f7
```
