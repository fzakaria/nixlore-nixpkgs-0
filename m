From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: 1.18.0 -> 1.18.1
Date: Fri, 14 Aug 2026 16:40:16 +0000
Message-ID: <551494.c5295810085@nixpkgs.nixlore.dev>
In-Reply-To: <551494@nixpkgs.nixlore.dev>
References: <551494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551494#issuecomment-5295810085
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-551494-to-release-26.05 origin/release-26.05
cd .worktree/backport-551494-to-release-26.05
git switch --create backport-551494-to-release-26.05
git cherry-pick -x d393b45c270b008cdbb7581f1d07f05df14da75d
```
