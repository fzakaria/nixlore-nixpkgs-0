From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vencord: 1.14.11 -> 1.14.13
Date: Sat, 09 May 2026 09:17:03 +0000
Message-ID: <518186.c4412136445@nixpkgs.nixlore.dev>
In-Reply-To: <518186@nixpkgs.nixlore.dev>
References: <518186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518186#issuecomment-4412136445
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-518186-to-release-25.11 origin/release-25.11
cd .worktree/backport-518186-to-release-25.11
git switch --create backport-518186-to-release-25.11
git cherry-pick -x 7b98a8ee2334a018e9f27d7c3362fbaa41b31902
```
