From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-desktop: 8.14.0 -> 8.15.0
Date: Mon, 22 Jun 2026 22:29:34 +0000
Message-ID: <534350.c4773644118@nixpkgs.nixlore.dev>
In-Reply-To: <534350@nixpkgs.nixlore.dev>
References: <534350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534350#issuecomment-4773644118
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-534350-to-release-26.05 origin/release-26.05
cd .worktree/backport-534350-to-release-26.05
git switch --create backport-534350-to-release-26.05
git cherry-pick -x a02715c3f5be6eb927abaae81df94b99200c272c 7bd21b94071b4a48e76c6b6fb0fca33bc09de3fd
```
