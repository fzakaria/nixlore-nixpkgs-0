From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,chromedriver: 151.0.7922.71 -> 151.0.7922.75
Date: Wed, 05 Aug 2026 19:06:37 +0000
Message-ID: <549579.c5196150304@nixpkgs.nixlore.dev>
In-Reply-To: <549579@nixpkgs.nixlore.dev>
References: <549579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549579#issuecomment-5196150304
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-549579-to-release-26.05 origin/release-26.05
cd .worktree/backport-549579-to-release-26.05
git switch --create backport-549579-to-release-26.05
git cherry-pick -x 01cbee65c29584af772a42d3a12dd0a5aa4a79ea
```
