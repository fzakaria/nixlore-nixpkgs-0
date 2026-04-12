From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightway: 0-unstable-2026-01-02 -> 0-unstable-2026-04-10
Date: Sun, 12 Apr 2026 09:34:13 +0000
Message-ID: <508536.c4231218708@nixpkgs.nixlore.dev>
In-Reply-To: <508536@nixpkgs.nixlore.dev>
References: <508536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508536#issuecomment-4231218708
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-508536-to-release-25.11 origin/release-25.11
cd .worktree/backport-508536-to-release-25.11
git switch --create backport-508536-to-release-25.11
git cherry-pick -x 1f32a6e6c2c360e47d707ac276678c800f15cf78
```
