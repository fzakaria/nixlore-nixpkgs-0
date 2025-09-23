From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker_28: 28.3.3 -> 28.4.0, docker_25: 25.0.12 -> 25.0.13
Date: Tue, 23 Sep 2025 13:36:39 +0000
Message-ID: <442404.c3324058397@nixpkgs.nixlore.dev>
In-Reply-To: <442404@nixpkgs.nixlore.dev>
References: <442404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442404#issuecomment-3324058397
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-442404-to-release-25.05 origin/release-25.05
cd .worktree/backport-442404-to-release-25.05
git switch --create backport-442404-to-release-25.05
git cherry-pick -x 0e0af0deab0a649fb7bfbf1105c690c7ddb7704f 96ccdeb40e111af6b9c59dd097c62ec8dd3c3085
```
