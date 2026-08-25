From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firebase-tools: 15.27.0 -> 15.28.1
Date: Tue, 25 Aug 2026 18:16:35 +0000
Message-ID: <555816.c5414749493@nixpkgs.nixlore.dev>
In-Reply-To: <555816@nixpkgs.nixlore.dev>
References: <555816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555816#issuecomment-5414749493
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-555816-to-release-26.05 origin/release-26.05
cd .worktree/backport-555816-to-release-26.05
git switch --create backport-555816-to-release-26.05
git cherry-pick -x b69413addf789fd64932825df1325a29f771a0e2
```
