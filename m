From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-pinyin-moegirl: 20251210 -> 20260109
Date: Tue, 13 Jan 2026 21:34:41 +0000
Message-ID: <479597.c3746670618@nixpkgs.nixlore.dev>
In-Reply-To: <479597@nixpkgs.nixlore.dev>
References: <479597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479597#issuecomment-3746670618
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-479597-to-release-25.11 origin/release-25.11
cd .worktree/backport-479597-to-release-25.11
git switch --create backport-479597-to-release-25.11
git cherry-pick -x 6a875a575617153854c7f3392062d972c05a8912
```
