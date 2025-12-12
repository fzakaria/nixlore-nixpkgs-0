From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.overriding: refactor and allow non-bool expected value
Date: Fri, 12 Dec 2025 08:14:49 +0000
Message-ID: <456848.c3645407330@nixpkgs.nixlore.dev>
In-Reply-To: <456848@nixpkgs.nixlore.dev>
References: <456848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456848#issuecomment-3645407330
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-456848-to-release-25.11 origin/release-25.11
cd .worktree/backport-456848-to-release-25.11
git switch --create backport-456848-to-release-25.11
git cherry-pick -x 53515684057852f6b82275ed3db44aa03b6b5a4d ffca1c4197f52aa58e1c0e600b874bd0e00999df
```
