From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dipc: 1.0.0 -> 1.1.0
Date: Tue, 23 Dec 2025 01:35:29 +0000
Message-ID: <472612.c3684735998@nixpkgs.nixlore.dev>
In-Reply-To: <472612@nixpkgs.nixlore.dev>
References: <472612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472612#issuecomment-3684735998
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-472612-to-release-25.11 origin/release-25.11
cd .worktree/backport-472612-to-release-25.11
git switch --create backport-472612-to-release-25.11
git cherry-pick -x 187ee7876ca2baea2a62686eb31c72ca442840e3 df9f124b6925d2fc3800de2eb927cc4980af4779
```
