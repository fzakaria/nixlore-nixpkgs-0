From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.diffusers: 0.36.0 -> 0.38.0
Date: Wed, 27 May 2026 17:52:40 +0000
Message-ID: <523702.c4557147523@nixpkgs.nixlore.dev>
In-Reply-To: <523702@nixpkgs.nixlore.dev>
References: <523702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523702#issuecomment-4557147523
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-523702-to-release-25.11 origin/release-25.11
cd .worktree/backport-523702-to-release-25.11
git switch --create backport-523702-to-release-25.11
git cherry-pick -x 94a8a565c0418a10e4a2a4eb474cd243ad34915a
```
