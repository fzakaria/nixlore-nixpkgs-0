From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reposilite: 3.5.25 -> 3.5.26
Date: Fri, 21 Nov 2025 16:30:15 +0000
Message-ID: <445048.c3563783802@nixpkgs.nixlore.dev>
In-Reply-To: <445048@nixpkgs.nixlore.dev>
References: <445048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445048#issuecomment-3563783802
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-445048-to-release-25.05 origin/release-25.05
cd .worktree/backport-445048-to-release-25.05
git switch --create backport-445048-to-release-25.05
git cherry-pick -x 3fef34abf5c0620e9968aed4b62d577214c60099
```
