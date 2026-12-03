From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/ISSUE_TEMPLATE: Mark 26.11 stable
Date: Thu, 03 Dec 2026 10:16:43 +0000
Message-ID: <597006.c7375000630@nixpkgs.nixlore.dev>
In-Reply-To: <597006@nixpkgs.nixlore.dev>
References: <597006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597006#issuecomment-7375000630
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-597006-to-release-26.11 origin/release-26.11
cd .worktree/backport-597006-to-release-26.11
git switch --create backport-597006-to-release-26.11
git cherry-pick -x bc9382a466c59fcf976b956457bf407398595cee
```
