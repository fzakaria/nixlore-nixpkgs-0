From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winbox4: 4.2 -> 4.3
Date: Tue, 21 Jul 2026 20:03:16 +0000
Message-ID: <544101.c5038500633@nixpkgs.nixlore.dev>
In-Reply-To: <544101@nixpkgs.nixlore.dev>
References: <544101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544101#issuecomment-5038500633
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-544101-to-release-26.05 origin/release-26.05
cd .worktree/backport-544101-to-release-26.05
git switch --create backport-544101-to-release-26.05
git cherry-pick -x 72f9cbd3c9ae3b344a1690b988d18c8691971fa0
```
