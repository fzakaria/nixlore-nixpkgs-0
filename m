From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: 2.7.7 -> 2.7.9
Date: Sat, 28 Feb 2026 22:07:12 +0000
Message-ID: <495315.c3978088066@nixpkgs.nixlore.dev>
In-Reply-To: <495315@nixpkgs.nixlore.dev>
References: <495315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495315#issuecomment-3978088066
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-495315-to-release-25.11 origin/release-25.11
cd .worktree/backport-495315-to-release-25.11
git switch --create backport-495315-to-release-25.11
git cherry-pick -x 3771fe1fdf8ab6db2294e64de0e9291bf9d67254
```
