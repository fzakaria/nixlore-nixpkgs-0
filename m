From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] routinator: 0.16.1 -> 0.16.2
Date: Sat, 28 Nov 2026 11:40:11 +0000
Message-ID: <593234.c7238703974@nixpkgs.nixlore.dev>
In-Reply-To: <593234@nixpkgs.nixlore.dev>
References: <593234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593234#issuecomment-7238703974
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-593234-to-release-26.11 origin/release-26.11
cd .worktree/backport-593234-to-release-26.11
git switch --create backport-593234-to-release-26.11
git cherry-pick -x 67ac22df54f879975b624b9e74aecae41d2c42a0
```
