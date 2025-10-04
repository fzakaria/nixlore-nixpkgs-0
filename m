From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freshrss: 1.26.3 -> 1.27.0
Date: Sat, 04 Oct 2025 12:54:02 +0000
Message-ID: <434852.c3368201695@nixpkgs.nixlore.dev>
In-Reply-To: <434852@nixpkgs.nixlore.dev>
References: <434852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434852#issuecomment-3368201695
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-434852-to-release-25.05 origin/release-25.05
cd .worktree/backport-434852-to-release-25.05
git switch --create backport-434852-to-release-25.05
git cherry-pick -x 56923231be7600fdaae8dbab218a41ba81a28f5d
```
