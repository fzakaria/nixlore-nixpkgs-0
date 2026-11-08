From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sub-store: 2.42.5 -> 2.44.5; sub-store-frontend: 2.34.1 -> 2.34.2
Date: Sun, 08 Nov 2026 09:26:43 +0000
Message-ID: <584021.c6719800385@nixpkgs.nixlore.dev>
In-Reply-To: <584021@nixpkgs.nixlore.dev>
References: <584021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584021#issuecomment-6719800385
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-584021-to-release-26.05 origin/release-26.05
cd .worktree/backport-584021-to-release-26.05
git switch --create backport-584021-to-release-26.05
git cherry-pick -x 63e99154b0a200eb4a0dde1dc33e8eb701d9f4e6 769c8843329e14bd73bc06fedda37dd5981891f7
```
