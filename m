From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-talk-desktop: fix missing libraries
Date: Sat, 29 Nov 2025 10:24:18 +0000
Message-ID: <466201.c3591543295@nixpkgs.nixlore.dev>
In-Reply-To: <466201@nixpkgs.nixlore.dev>
References: <466201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466201#issuecomment-3591543295
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-466201-to-release-25.11 origin/release-25.11
cd .worktree/backport-466201-to-release-25.11
git switch --create backport-466201-to-release-25.11
git cherry-pick -x 5ee47c1586442cc340cc1d5965759f6bf88940b8
```
