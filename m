From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tail-tray: 0.2.29 -> 0.2.30
Date: Mon, 02 Mar 2026 16:37:24 +0000
Message-ID: <495876.c3985483500@nixpkgs.nixlore.dev>
In-Reply-To: <495876@nixpkgs.nixlore.dev>
References: <495876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495876#issuecomment-3985483500
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-495876-to-release-25.11 origin/release-25.11
cd .worktree/backport-495876-to-release-25.11
git switch --create backport-495876-to-release-25.11
git cherry-pick -x 207e93f599897fde8d866d11968ef0bd4e9df4ad
```
