From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-25.11] openvswitch: 3.6.1 -> 3.6.2
Date: Thu, 19 Feb 2026 15:07:57 +0000
Message-ID: <489828.c3927870771@nixpkgs.nixlore.dev>
In-Reply-To: <489828@nixpkgs.nixlore.dev>
References: <489828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489828#issuecomment-3927870771
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-489828-to-release-25.11 origin/release-25.11
cd .worktree/backport-489828-to-release-25.11
git switch --create backport-489828-to-release-25.11
git cherry-pick -x 0a402633ca55f2c8292cbe0b7720dcd071b8cb93
```
