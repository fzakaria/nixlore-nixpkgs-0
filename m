From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnx: 1.21.0 -> 1.22.0
Date: Sat, 12 Sep 2026 18:23:32 +0000
Message-ID: <531985.c5647813500@nixpkgs.nixlore.dev>
In-Reply-To: <531985@nixpkgs.nixlore.dev>
References: <531985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531985#issuecomment-5647813500
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-531985-to-release-26.05 origin/release-26.05
cd .worktree/backport-531985-to-release-26.05
git switch --create backport-531985-to-release-26.05
git cherry-pick -x 3318f06243a636ec19bb1eff6858ab5ccd9e8e5a
```
