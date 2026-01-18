From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigsum: 0.13.1 -> 0.14.0
Date: Sun, 18 Jan 2026 11:24:33 +0000
Message-ID: <481270.c3765189360@nixpkgs.nixlore.dev>
In-Reply-To: <481270@nixpkgs.nixlore.dev>
References: <481270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481270#issuecomment-3765189360
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-481270-to-release-25.11 origin/release-25.11
cd .worktree/backport-481270-to-release-25.11
git switch --create backport-481270-to-release-25.11
git cherry-pick -x c7c12c18d7adf514232f6adb7f460f4dfe021c90
```
