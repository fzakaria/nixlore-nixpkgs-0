From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_22: 22.23.2 -> 22.23.3
Date: Wed, 23 Sep 2026 17:54:26 +0000
Message-ID: <566271.c5800059414@nixpkgs.nixlore.dev>
In-Reply-To: <566271@nixpkgs.nixlore.dev>
References: <566271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566271#issuecomment-5800059414
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-566271-to-release-26.05 origin/release-26.05
cd .worktree/backport-566271-to-release-26.05
git switch --create backport-566271-to-release-26.05
git cherry-pick -x 9bd86efc1462a42c1b5f2f8347e09a66d44728f0
```
