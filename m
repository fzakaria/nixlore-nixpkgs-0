From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: pycharm/idea unified builds; deprecate writerside & aqua
Date: Mon, 15 Dec 2025 15:48:00 +0000
Message-ID: <466331.c3656353068@nixpkgs.nixlore.dev>
In-Reply-To: <466331@nixpkgs.nixlore.dev>
References: <466331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466331#issuecomment-3656353068
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-466331-to-release-25.11 origin/release-25.11
cd .worktree/backport-466331-to-release-25.11
git switch --create backport-466331-to-release-25.11
git cherry-pick -x 2843a9ae458e2563041ffbdaa601458a95b0b0c4
```
