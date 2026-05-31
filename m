From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {lemonbar,lemonbar-xft}: move to by-name
Date: Sun, 31 May 2026 13:58:26 +0000
Message-ID: <525985.c4586934565@nixpkgs.nixlore.dev>
In-Reply-To: <525985@nixpkgs.nixlore.dev>
References: <525985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525985#issuecomment-4586934565
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-525985-to-release-26.05 origin/release-26.05
cd .worktree/backport-525985-to-release-26.05
git switch --create backport-525985-to-release-26.05
git cherry-pick -x 25da47049d5925e7d67329d642fc3fe087d24e36
```
