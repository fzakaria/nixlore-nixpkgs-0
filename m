From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script/labels: auto close package request issues
Date: Fri, 29 Aug 2025 19:20:18 +0000
Message-ID: <434730.c3237982854@nixpkgs.nixlore.dev>
In-Reply-To: <434730@nixpkgs.nixlore.dev>
References: <434730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434730#issuecomment-3237982854
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-434730-to-release-25.05 origin/release-25.05
cd .worktree/backport-434730-to-release-25.05
git switch --create backport-434730-to-release-25.05
git cherry-pick -x 57cf2183572a58d55048d63bea00a0a0c46ea1ea b5dee53399e985f074d579dc439c1282ee9cb033
```
