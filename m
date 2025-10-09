From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sing-box: set home and cwd to state directory
Date: Thu, 09 Oct 2025 00:09:55 +0000
Message-ID: <446379.c3383613418@nixpkgs.nixlore.dev>
In-Reply-To: <446379@nixpkgs.nixlore.dev>
References: <446379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446379#issuecomment-3383613418
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-446379-to-release-25.05 origin/release-25.05
cd .worktree/backport-446379-to-release-25.05
git switch --create backport-446379-to-release-25.05
git cherry-pick -x f1cd27b8a0367c82ce10248c7eb01572851bc9eb
```
