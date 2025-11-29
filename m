From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: 7.7.3851.54 -> 7.7.3851.56
Date: Sat, 29 Nov 2025 10:47:51 +0000
Message-ID: <466151.c3591557112@nixpkgs.nixlore.dev>
In-Reply-To: <466151@nixpkgs.nixlore.dev>
References: <466151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466151#issuecomment-3591557112
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-466151-to-release-25.05 origin/release-25.05
cd .worktree/backport-466151-to-release-25.05
git switch --create backport-466151-to-release-25.05
git cherry-pick -x 22b7318c924f5569fe5712cc5e54b8146ae73b7c
```
