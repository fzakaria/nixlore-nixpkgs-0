From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: patch for crash when r2 is in PATH
Date: Tue, 15 Sep 2026 23:19:17 +0000
Message-ID: <562900.c5689446042@nixpkgs.nixlore.dev>
In-Reply-To: <562900@nixpkgs.nixlore.dev>
References: <562900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562900#issuecomment-5689446042
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-562900-to-release-26.05 origin/release-26.05
cd .worktree/backport-562900-to-release-26.05
git switch --create backport-562900-to-release-26.05
git cherry-pick -x 0f2590fbc9e8387563a854a58ec37ab4fe23e017
```
