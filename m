From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: warn about merge commits in pull requests
Date: Sun, 29 Nov 2026 03:15:21 +0000
Message-ID: <585847.c7249936362@nixpkgs.nixlore.dev>
In-Reply-To: <585847@nixpkgs.nixlore.dev>
References: <585847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585847#issuecomment-7249936362
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-585847-to-release-26.05 origin/release-26.05
cd .worktree/backport-585847-to-release-26.05
git switch --create backport-585847-to-release-26.05
git cherry-pick -x 6a04aab4a9e59556ae62620edad823cb8c89b90b 3132f216ad6a158bdc73e28562f0e0cc3e8c2f12
```
