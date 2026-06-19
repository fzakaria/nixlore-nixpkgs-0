From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellhub-agent: 0.25.0 -> 0.25.1
Date: Fri, 19 Jun 2026 01:37:11 +0000
Message-ID: <533121.c4747583626@nixpkgs.nixlore.dev>
In-Reply-To: <533121@nixpkgs.nixlore.dev>
References: <533121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533121#issuecomment-4747583626
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-533121-to-release-26.05 origin/release-26.05
cd .worktree/backport-533121-to-release-26.05
git switch --create backport-533121-to-release-26.05
git cherry-pick -x 77dc687931602d4d3a6823279bcc3121aec8ab86
```
