From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron-source.electron_39: remove, electron_39-bin: mark as insecure
Date: Thu, 28 May 2026 12:40:11 +0000
Message-ID: <521310.c4564055791@nixpkgs.nixlore.dev>
In-Reply-To: <521310@nixpkgs.nixlore.dev>
References: <521310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521310#issuecomment-4564055791
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-521310-to-release-25.11 origin/release-25.11
cd .worktree/backport-521310-to-release-25.11
git switch --create backport-521310-to-release-25.11
git cherry-pick -x 65b67d5ec15dd75a7fa3a4251e2f324f0921c70c 4e2f3b4904cb4f51b86405b3daff33a53f485ca3
```
