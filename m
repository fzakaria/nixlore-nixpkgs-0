From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnx: 1.20.1 -> 1.21.0
Date: Mon, 13 Apr 2026 23:47:38 +0000
Message-ID: <504718.c4240328254@nixpkgs.nixlore.dev>
In-Reply-To: <504718@nixpkgs.nixlore.dev>
References: <504718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504718#issuecomment-4240328254
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-504718-to-release-25.11 origin/release-25.11
cd .worktree/backport-504718-to-release-25.11
git switch --create backport-504718-to-release-25.11
git cherry-pick -x a7620c8fa2c0f977477e41a86712df0c87d1c4a7 5cba620458d9e7132af0d442a4bf22ac5880f192
```
