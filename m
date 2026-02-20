From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-runner: 12.6.4 -> 12.7.0
Date: Fri, 20 Feb 2026 14:50:55 +0000
Message-ID: <492254.c3935379737@nixpkgs.nixlore.dev>
In-Reply-To: <492254@nixpkgs.nixlore.dev>
References: <492254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492254#issuecomment-3935379737
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-492254-to-release-25.11 origin/release-25.11
cd .worktree/backport-492254-to-release-25.11
git switch --create backport-492254-to-release-25.11
git cherry-pick -x 2d7456bb562619e6df826ca961514a74d02aeecf
```
