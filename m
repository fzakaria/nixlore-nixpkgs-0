From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mochi: 1.21.17 -> 26.8.2
Date: Tue, 18 Aug 2026 13:14:44 +0000
Message-ID: <553451.c5328685821@nixpkgs.nixlore.dev>
In-Reply-To: <553451@nixpkgs.nixlore.dev>
References: <553451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553451#issuecomment-5328685821
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-553451-to-release-26.05 origin/release-26.05
cd .worktree/backport-553451-to-release-26.05
git switch --create backport-553451-to-release-26.05
git cherry-pick -x 689a863d1e870d8d3cccf71b55e4a20566709cba
```
