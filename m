From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: 0.10.1 -> 0.10.2
Date: Thu, 02 Jul 2026 05:35:11 +0000
Message-ID: <537532.c4862531585@nixpkgs.nixlore.dev>
In-Reply-To: <537532@nixpkgs.nixlore.dev>
References: <537532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537532#issuecomment-4862531585
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-537532-to-release-26.05 origin/release-26.05
cd .worktree/backport-537532-to-release-26.05
git switch --create backport-537532-to-release-26.05
git cherry-pick -x 47ae899700580ea975c3aa01a8379a62d3fe301d
```
