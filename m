From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pleroma 2.10.0 -> 2.10.2
Date: Tue, 19 May 2026 15:34:47 +0000
Message-ID: <521967.c4489398539@nixpkgs.nixlore.dev>
In-Reply-To: <521967@nixpkgs.nixlore.dev>
References: <521967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521967#issuecomment-4489398539
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-521967-to-release-25.11 origin/release-25.11
cd .worktree/backport-521967-to-release-25.11
git switch --create backport-521967-to-release-25.11
git cherry-pick -x bb12c34fb63a46f3045401530257ac751f08aac0
```
