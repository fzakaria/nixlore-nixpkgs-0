From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-talk-desktop: fix pipewire audio issue
Date: Thu, 26 Mar 2026 15:30:05 +0000
Message-ID: <499506.c4135985476@nixpkgs.nixlore.dev>
In-Reply-To: <499506@nixpkgs.nixlore.dev>
References: <499506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499506#issuecomment-4135985476
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-499506-to-release-25.11 origin/release-25.11
cd .worktree/backport-499506-to-release-25.11
git switch --create backport-499506-to-release-25.11
git cherry-pick -x 5b90ef46d34f097fabd5a9d92a986ccd7e777c6f
```
