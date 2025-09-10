From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord: replace `systemd` with `systemdLibs`
Date: Wed, 10 Sep 2025 14:07:10 +0000
Message-ID: <441288.c3275143724@nixpkgs.nixlore.dev>
In-Reply-To: <441288@nixpkgs.nixlore.dev>
References: <441288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441288#issuecomment-3275143724
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-441288-to-release-25.05 origin/release-25.05
cd .worktree/backport-441288-to-release-25.05
git switch --create backport-441288-to-release-25.05
git cherry-pick -x 46bb333b76aa80764c6d70e138f40b2bf0636851 178c3451771ecb5cd6eb9e170f9dc7f532f4880c
```
