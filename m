From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dependency-track: 4.14.1 -> 4.14.2; include patch for node 22 support
Date: Mon, 13 Jul 2026 12:22:54 +0000
Message-ID: <539270.c4957891935@nixpkgs.nixlore.dev>
In-Reply-To: <539270@nixpkgs.nixlore.dev>
References: <539270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539270#issuecomment-4957891935
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-539270-to-release-26.05 origin/release-26.05
cd .worktree/backport-539270-to-release-26.05
git switch --create backport-539270-to-release-26.05
git cherry-pick -x 06177fed6ffde239dff17f6e244111b1ae586b93
```
