From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_xanmod, linux_xanmod_latest: 2025-08-28
Date: Fri, 29 Aug 2025 10:08:01 +0000
Message-ID: <438195.c3236491464@nixpkgs.nixlore.dev>
In-Reply-To: <438195@nixpkgs.nixlore.dev>
References: <438195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438195#issuecomment-3236491464
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-438195-to-release-25.05 origin/release-25.05
cd .worktree/backport-438195-to-release-25.05
git switch --create backport-438195-to-release-25.05
git cherry-pick -x 95834ed8ea567c60e5d5215d447bd5ab521364b6 a75b949eb75814571668942fbb141c7b3720a608 3a485334a7340b9f6bea734453b0fea1196453e7
```
