From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop-bin: 7.79.0 -> 7.80.0
Date: Mon, 24 Nov 2025 23:12:16 +0000
Message-ID: <463502.c3573098657@nixpkgs.nixlore.dev>
In-Reply-To: <463502@nixpkgs.nixlore.dev>
References: <463502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463502#issuecomment-3573098657
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-463502-to-release-25.11 origin/release-25.11
cd .worktree/backport-463502-to-release-25.11
git switch --create backport-463502-to-release-25.11
git cherry-pick -x fbc6fe26144ddd0005b4617b95502265a952f3f1 5822ea6cf59c53175299958c01a192ca4a714b11 ade918b6813412491492ba0cdba172234807998b
```
