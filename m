From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-enhance: 0.7.0 -> 0.7.2
Date: Thu, 24 Sep 2026 12:52:23 +0000
Message-ID: <566447.c5814484442@nixpkgs.nixlore.dev>
In-Reply-To: <566447@nixpkgs.nixlore.dev>
References: <566447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566447#issuecomment-5814484442
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-566447-to-release-26.05 origin/release-26.05
cd .worktree/backport-566447-to-release-26.05
git switch --create backport-566447-to-release-26.05
git cherry-pick -x 5b130577c813f3f79f472109b656c0529ba62850
```
