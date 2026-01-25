From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-ge-bin: GE-Proton10-28 -> GE-Proton10-29
Date: Sun, 25 Jan 2026 12:16:12 +0000
Message-ID: <483472.c3796534881@nixpkgs.nixlore.dev>
In-Reply-To: <483472@nixpkgs.nixlore.dev>
References: <483472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483472#issuecomment-3796534881
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-483472-to-release-25.11 origin/release-25.11
cd .worktree/backport-483472-to-release-25.11
git switch --create backport-483472-to-release-25.11
git cherry-pick -x cfc1ff230f4522ae5d7e45f8d5d1df4cf26fd1ef
```
