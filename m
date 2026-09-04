From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode: 1.133.0 -> 1.135.0
Date: Fri, 04 Sep 2026 05:20:30 +0000
Message-ID: <556867.c5536080089@nixpkgs.nixlore.dev>
In-Reply-To: <556867@nixpkgs.nixlore.dev>
References: <556867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556867#issuecomment-5536080089
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-556867-to-release-26.05 origin/release-26.05
cd .worktree/backport-556867-to-release-26.05
git switch --create backport-556867-to-release-26.05
git cherry-pick -x a6e0f597736e986e4a75534064d08a991351458f 9ac553db7398a97cb205c4f1965262934d30c901
```
