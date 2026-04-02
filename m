From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] static-web-server: 2.39.0 -> 2.42.0
Date: Thu, 02 Apr 2026 06:22:32 +0000
Message-ID: <505266.c4174960035@nixpkgs.nixlore.dev>
In-Reply-To: <505266@nixpkgs.nixlore.dev>
References: <505266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505266#issuecomment-4174960035
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-505266-to-release-25.11 origin/release-25.11
cd .worktree/backport-505266-to-release-25.11
git switch --create backport-505266-to-release-25.11
git cherry-pick -x 39b9194723f5161ff824d3d509ea7838e4720de8 2ab659f08c513c20fa7929fb3edfc401c2b89569
```
