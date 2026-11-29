From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 26.9 -> 26.11
Date: Sun, 29 Nov 2026 20:57:01 +0000
Message-ID: <594886.c7262484093@nixpkgs.nixlore.dev>
In-Reply-To: <594886@nixpkgs.nixlore.dev>
References: <594886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594886#issuecomment-7262484093
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-594886-to-release-26.11 origin/release-26.11
cd .worktree/backport-594886-to-release-26.11
git switch --create backport-594886-to-release-26.11
git cherry-pick -x 1a6468f9d9432c1a23e5098a43f2af465c64e33b c413712a6f388eb9f126c4bf27e201269a1ef945
```
