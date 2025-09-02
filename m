From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packages-config.nix: remove redundant package sets
Date: Tue, 02 Sep 2025 19:50:15 +0000
Message-ID: <436841.c3246590266@nixpkgs.nixlore.dev>
In-Reply-To: <436841@nixpkgs.nixlore.dev>
References: <436841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436841#issuecomment-3246590266
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-436841-to-release-25.05 origin/release-25.05
cd .worktree/backport-436841-to-release-25.05
git switch --create backport-436841-to-release-25.05
git cherry-pick -x 52e38450f49c2739ef0a2c41f9b8ffc7f9d643cc
```
