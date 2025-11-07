From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 1.7.38 -> 2.0.64
Date: Fri, 07 Nov 2025 05:28:06 +0000
Message-ID: <456882.c3500795350@nixpkgs.nixlore.dev>
In-Reply-To: <456882@nixpkgs.nixlore.dev>
References: <456882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456882#issuecomment-3500795350
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-456882-to-release-25.05 origin/release-25.05
cd .worktree/backport-456882-to-release-25.05
git switch --create backport-456882-to-release-25.05
git cherry-pick -x 86c0e22c9c6d8525950e9dff7b3fdec01b58f16c
```
