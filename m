From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valhalla: 3.8.3 -> 3.9.0
Date: Sun, 04 Oct 2026 15:06:12 +0000
Message-ID: <514699.c5981385734@nixpkgs.nixlore.dev>
In-Reply-To: <514699@nixpkgs.nixlore.dev>
References: <514699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514699#issuecomment-5981385734
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-514699-to-release-26.05 origin/release-26.05
cd .worktree/backport-514699-to-release-26.05
git switch --create backport-514699-to-release-26.05
git cherry-pick -x 771c52cb0262224f779484dd3b41d22cdeb54eb9
```
