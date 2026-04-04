From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: 9.5.0 -> 9.6.0
Date: Sat, 04 Apr 2026 07:18:54 +0000
Message-ID: <505019.c4186657476@nixpkgs.nixlore.dev>
In-Reply-To: <505019@nixpkgs.nixlore.dev>
References: <505019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505019#issuecomment-4186657476
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-505019-to-release-25.11 origin/release-25.11
cd .worktree/backport-505019-to-release-25.11
git switch --create backport-505019-to-release-25.11
git cherry-pick -x 4c860b11fd4ebef9567f22f4afd56ebdebb316b1
```
