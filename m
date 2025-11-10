From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rapidocr-onnxruntime: fix aarch64-linux build
Date: Mon, 10 Nov 2025 15:51:48 +0000
Message-ID: <458575.c3512535634@nixpkgs.nixlore.dev>
In-Reply-To: <458575@nixpkgs.nixlore.dev>
References: <458575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458575#issuecomment-3512535634
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-458575-to-release-25.05 origin/release-25.05
cd .worktree/backport-458575-to-release-25.05
git switch --create backport-458575-to-release-25.05
git cherry-pick -x 3f0c046c5b41319aa8d651e054f9349dcc527676
```
