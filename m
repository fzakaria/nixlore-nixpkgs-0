From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,chromedriver: 150.0.7871.186 -> 151.0.7922.71
Date: Thu, 30 Jul 2026 13:35:25 +0000
Message-ID: <547085.c5131514543@nixpkgs.nixlore.dev>
In-Reply-To: <547085@nixpkgs.nixlore.dev>
References: <547085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547085#issuecomment-5131514543
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-547085-to-release-26.05 origin/release-26.05
cd .worktree/backport-547085-to-release-26.05
git switch --create backport-547085-to-release-26.05
git cherry-pick -x dc83067caac90eb045fb1d03b7940a4f2964973f
```
