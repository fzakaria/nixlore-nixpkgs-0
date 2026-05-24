From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplex-chat-desktop: 6.5.1 -> 6.5.2
Date: Sun, 24 May 2026 20:37:49 +0000
Message-ID: <521051.c4529899243@nixpkgs.nixlore.dev>
In-Reply-To: <521051@nixpkgs.nixlore.dev>
References: <521051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521051#issuecomment-4529899243
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-521051-to-release-26.05 origin/release-26.05
cd .worktree/backport-521051-to-release-26.05
git switch --create backport-521051-to-release-26.05
git cherry-pick -x 11ee6a459f256804d8b551fa50c8a971955d8a63
```
