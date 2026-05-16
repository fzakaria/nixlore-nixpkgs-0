From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbo-unwrapped: 2.9.6 -> 2.9.14
Date: Sat, 16 May 2026 14:20:32 +0000
Message-ID: <518655.c4467110441@nixpkgs.nixlore.dev>
In-Reply-To: <518655@nixpkgs.nixlore.dev>
References: <518655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518655#issuecomment-4467110441
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-518655-to-release-25.11 origin/release-25.11
cd .worktree/backport-518655-to-release-25.11
git switch --create backport-518655-to-release-25.11
git cherry-pick -x 37910ef0d83bf8a02dbcc6facbaa815b5c2e61e5
```
