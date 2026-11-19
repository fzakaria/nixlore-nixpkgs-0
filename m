From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 8.32.0 -> 8.35.0
Date: Thu, 19 Nov 2026 10:41:55 +0000
Message-ID: <585534.c7006766665@nixpkgs.nixlore.dev>
In-Reply-To: <585534@nixpkgs.nixlore.dev>
References: <585534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585534#issuecomment-7006766665
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-585534-to-release-26.05 origin/release-26.05
cd .worktree/backport-585534-to-release-26.05
git switch --create backport-585534-to-release-26.05
git cherry-pick -x d2ba23d852656c857ec0a6f29037414e97e2ae19
```
