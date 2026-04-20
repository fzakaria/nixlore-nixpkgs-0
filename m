From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] weblate: 5.15.1 -> 5.15.2
Date: Mon, 20 Apr 2026 23:39:10 +0000
Message-ID: <480144.c4284944965@nixpkgs.nixlore.dev>
In-Reply-To: <480144@nixpkgs.nixlore.dev>
References: <480144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480144#issuecomment-4284944965
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-480144-to-release-25.11 origin/release-25.11
cd .worktree/backport-480144-to-release-25.11
git switch --create backport-480144-to-release-25.11
git cherry-pick -x fb1e5dffbca65a17fc4c80ce8f89a814c5e6b486 d228e7cae7fd86e0f6940c837dfedb152882805d 4172593eafeaf02b0e20bf6a5e05bc66095a7a1d cd522a0e6c687eb90e7253d17fa33f97c6b805e3
```
