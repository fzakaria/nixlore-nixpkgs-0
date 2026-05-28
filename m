From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.authlib: 1.7.0 -> 1.7.2
Date: Thu, 28 May 2026 22:59:33 +0000
Message-ID: <523956.c4569020848@nixpkgs.nixlore.dev>
In-Reply-To: <523956@nixpkgs.nixlore.dev>
References: <523956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523956#issuecomment-4569020848
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-523956-to-release-25.11 origin/release-25.11
cd .worktree/backport-523956-to-release-25.11
git switch --create backport-523956-to-release-25.11
git cherry-pick -x 9f1e6fd49c090f99c61b646366ea4d485fbd0bcc
```
