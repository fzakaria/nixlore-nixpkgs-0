From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.distributed: 2025.12.0 -> 2026.1.1
Date: Tue, 27 Jan 2026 07:20:21 +0000
Message-ID: <481343.c3803526809@nixpkgs.nixlore.dev>
In-Reply-To: <481343@nixpkgs.nixlore.dev>
References: <481343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481343#issuecomment-3803526809
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-481343-to-release-25.11 origin/release-25.11
cd .worktree/backport-481343-to-release-25.11
git switch --create backport-481343-to-release-25.11
git cherry-pick -x 79d77cf667d3a9b89c1d4df41111d7b649106aab
```
