From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hedgedoc: 1.12.0 -> 1.12.3
Date: Tue, 01 Dec 2026 12:35:20 +0000
Message-ID: <595806.c7311356879@nixpkgs.nixlore.dev>
In-Reply-To: <595806@nixpkgs.nixlore.dev>
References: <595806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595806#issuecomment-7311356879
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-595806-to-release-26.05 origin/release-26.05
cd .worktree/backport-595806-to-release-26.05
git switch --create backport-595806-to-release-26.05
git cherry-pick -x 8c10034f4b4a28f5b386e654b167ccfa2922c64e
```
