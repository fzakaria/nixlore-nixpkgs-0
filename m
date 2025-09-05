From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teamviewer: 15.68.5 -> 15.69.4
Date: Fri, 05 Sep 2025 16:21:00 +0000
Message-ID: <440126.c3258940733@nixpkgs.nixlore.dev>
In-Reply-To: <440126@nixpkgs.nixlore.dev>
References: <440126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440126#issuecomment-3258940733
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-440126-to-release-25.05 origin/release-25.05
cd .worktree/backport-440126-to-release-25.05
git switch --create backport-440126-to-release-25.05
git cherry-pick -x c82d3dadc865b8ea2f2c88e1499273ed2837c53a
```
