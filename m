From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] breaktimer: Use electron 41
Date: Wed, 08 Jul 2026 21:27:06 +0000
Message-ID: <537979.c4919369346@nixpkgs.nixlore.dev>
In-Reply-To: <537979@nixpkgs.nixlore.dev>
References: <537979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537979#issuecomment-4919369346
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-537979-to-release-26.05 origin/release-26.05
cd .worktree/backport-537979-to-release-26.05
git switch --create backport-537979-to-release-26.05
git cherry-pick -x 741d9fe43a26e7494b783634cddc9af69e6c8203
```
