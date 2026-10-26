From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflared: 2026.10.1 -> 2026.10.3
Date: Mon, 26 Oct 2026 19:29:09 +0000
Message-ID: <576762.c6425375199@nixpkgs.nixlore.dev>
In-Reply-To: <576762@nixpkgs.nixlore.dev>
References: <576762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576762#issuecomment-6425375199
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-576762-to-release-26.05 origin/release-26.05
cd .worktree/backport-576762-to-release-26.05
git switch --create backport-576762-to-release-26.05
git cherry-pick -x 6ed958b166ece07c2ef51894610b876cbcda6a93
```
