From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immich: fix thumbnail generation for raw photos
Date: Tue, 14 Oct 2025 16:04:07 +0000
Message-ID: <451048.c3402617375@nixpkgs.nixlore.dev>
In-Reply-To: <451048@nixpkgs.nixlore.dev>
References: <451048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451048#issuecomment-3402617375
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-451048-to-release-25.05 origin/release-25.05
cd .worktree/backport-451048-to-release-25.05
git switch --create backport-451048-to-release-25.05
git cherry-pick -x ed2447c6336e5ddcb60faac5e89d2b6e1ce66bda a6c712b2619f46881462a63b4e5cf2ca04b01d56
```
