From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wakapi: 2.17.4 -> 2.17.5
Date: Tue, 04 Aug 2026 19:01:52 +0000
Message-ID: <543027.c5183392591@nixpkgs.nixlore.dev>
In-Reply-To: <543027@nixpkgs.nixlore.dev>
References: <543027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543027#issuecomment-5183392591
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-543027-to-release-26.05 origin/release-26.05
cd .worktree/backport-543027-to-release-26.05
git switch --create backport-543027-to-release-26.05
git cherry-pick -x bb16c4d7a8f380e68faa9534384069de035a8d5c
```
