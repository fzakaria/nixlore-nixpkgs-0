From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron-source.electron_41: remove, electron_41-bin: mark as insecure
Date: Wed, 09 Sep 2026 21:59:41 +0000
Message-ID: <555103.c5609321556@nixpkgs.nixlore.dev>
In-Reply-To: <555103@nixpkgs.nixlore.dev>
References: <555103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555103#issuecomment-5609321556
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-555103-to-release-26.05 origin/release-26.05
cd .worktree/backport-555103-to-release-26.05
git switch --create backport-555103-to-release-26.05
git cherry-pick -x 699d52fc3a707ee066f7f01f637f13a36d9fd7a7 705d2755cbd8f8c606771a06f42a638999312715
```
