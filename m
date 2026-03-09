From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonlight: 1.3.39 -> 2026.2.1
Date: Mon, 09 Mar 2026 12:48:53 +0000
Message-ID: <489470.c4023520347@nixpkgs.nixlore.dev>
In-Reply-To: <489470@nixpkgs.nixlore.dev>
References: <489470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489470#issuecomment-4023520347
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-489470-to-release-25.11 origin/release-25.11
cd .worktree/backport-489470-to-release-25.11
git switch --create backport-489470-to-release-25.11
git cherry-pick -x 0088bc55d3839cc3288e195952c49e98bbf467e8
```
