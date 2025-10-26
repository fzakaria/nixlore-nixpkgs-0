From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] static-web-server: 2.38.1 -> 2.39.0
Date: Sun, 26 Oct 2025 11:21:04 +0000
Message-ID: <455702.c3448434767@nixpkgs.nixlore.dev>
In-Reply-To: <455702@nixpkgs.nixlore.dev>
References: <455702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455702#issuecomment-3448434767
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-455702-to-release-25.05 origin/release-25.05
cd .worktree/backport-455702-to-release-25.05
git switch --create backport-455702-to-release-25.05
git cherry-pick -x 084f8034d5989ab509ef729549474271f0b20341
```
