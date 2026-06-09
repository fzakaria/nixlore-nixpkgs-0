From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake-checker: 0.2.11 -> 0.2.13
Date: Tue, 09 Jun 2026 10:10:37 +0000
Message-ID: <525396.c4658706236@nixpkgs.nixlore.dev>
In-Reply-To: <525396@nixpkgs.nixlore.dev>
References: <525396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525396#issuecomment-4658706236
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-525396-to-release-25.11 origin/release-25.11
cd .worktree/backport-525396-to-release-25.11
git switch --create backport-525396-to-release-25.11
git cherry-pick -x de136dee27cc7730076bd08179caf6faadd76b3a
```
