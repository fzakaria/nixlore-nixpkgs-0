From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: 7.6.3797.63 -> 7.7.3851.54
Date: Fri, 28 Nov 2025 00:21:23 +0000
Message-ID: <465767.c3587567643@nixpkgs.nixlore.dev>
In-Reply-To: <465767@nixpkgs.nixlore.dev>
References: <465767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465767#issuecomment-3587567643
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-465767-to-release-25.05 origin/release-25.05
cd .worktree/backport-465767-to-release-25.05
git switch --create backport-465767-to-release-25.05
git cherry-pick -x f3d512ed5e4a4f182c717a02a20aeec2b5f9df80
```
