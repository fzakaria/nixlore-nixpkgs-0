From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] civetweb: 1.15 -> 1.16, apply patch for CVE-2025-55763
Date: Mon, 06 Oct 2025 11:09:18 +0000
Message-ID: <446986.c3371074281@nixpkgs.nixlore.dev>
In-Reply-To: <446986@nixpkgs.nixlore.dev>
References: <446986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446986#issuecomment-3371074281
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-446986-to-release-25.05 origin/release-25.05
cd .worktree/backport-446986-to-release-25.05
git switch --create backport-446986-to-release-25.05
git cherry-pick -x c6865071169c19978760626e936f12f9c8bf40f3 37bb134c12d92d1e7139c42dccdbd450ba8da11e f9284ceeeb49836e1d5f1198cd89018283f724c0
```
