From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boringssl: 0.20260526.0 -> 0.20260803.0
Date: Mon, 03 Aug 2026 15:52:01 +0000
Message-ID: <548746.c5168661334@nixpkgs.nixlore.dev>
In-Reply-To: <548746@nixpkgs.nixlore.dev>
References: <548746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548746#issuecomment-5168661334
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-548746-to-release-26.05 origin/release-26.05
cd .worktree/backport-548746-to-release-26.05
git switch --create backport-548746-to-release-26.05
git cherry-pick -x 847b648097a5cf5b4dc71a6e4d47a22a26b189e7 f68f32a21248732ec25bf496295b7a02227a0a95
```
