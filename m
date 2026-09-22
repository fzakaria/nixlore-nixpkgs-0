From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc14: backport patch to fix an ICE on aarch64
Date: Tue, 22 Sep 2026 04:59:52 +0000
Message-ID: <564868.c5771437907@nixpkgs.nixlore.dev>
In-Reply-To: <564868@nixpkgs.nixlore.dev>
References: <564868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564868#issuecomment-5771437907
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-564868-to-release-26.05 origin/release-26.05
cd .worktree/backport-564868-to-release-26.05
git switch --create backport-564868-to-release-26.05
git cherry-pick -x 99bb9193fbeac47d8b1de1fb3e260428c7a0aa6c
```
