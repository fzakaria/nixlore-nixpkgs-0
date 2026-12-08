From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etherpad-lite: 3.3.22 -> 3.3.24
Date: Tue, 08 Dec 2026 12:19:36 +0000
Message-ID: <599182.c7516703627@nixpkgs.nixlore.dev>
In-Reply-To: <599182@nixpkgs.nixlore.dev>
References: <599182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599182#issuecomment-7516703627
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-599182-to-release-26.11 origin/release-26.11
cd .worktree/backport-599182-to-release-26.11
git switch --create backport-599182-to-release-26.11
git cherry-pick -x bb8903feb5b2a29f2d038e98e61f3857b957e8be
```
