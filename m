From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udp2raw: 20230206.0 -> 20261129.0
Date: Fri, 04 Dec 2026 00:16:16 +0000
Message-ID: <595469.c7396581630@nixpkgs.nixlore.dev>
In-Reply-To: <595469@nixpkgs.nixlore.dev>
References: <595469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595469#issuecomment-7396581630
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-595469-to-release-26.11 origin/release-26.11
cd .worktree/backport-595469-to-release-26.11
git switch --create backport-595469-to-release-26.11
git cherry-pick -x 4adfe6c164f77e1507f50f56077da0e8420210f4
```
