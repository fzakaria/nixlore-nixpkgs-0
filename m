From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zellij: 0.44.0 -> 0.44.1
Date: Mon, 20 Apr 2026 09:57:02 +0000
Message-ID: <507617.c4279596031@nixpkgs.nixlore.dev>
In-Reply-To: <507617@nixpkgs.nixlore.dev>
References: <507617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507617#issuecomment-4279596031
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-507617-to-release-25.11 origin/release-25.11
cd .worktree/backport-507617-to-release-25.11
git switch --create backport-507617-to-release-25.11
git cherry-pick -x 5d3a836e9849f6a57a54fe5d957d5746bd4d57dc
```
