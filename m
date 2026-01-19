From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflare-warp: add darwin support, 2025.9.558 -> 2025.10.186.0
Date: Mon, 19 Jan 2026 10:44:40 +0000
Message-ID: <481432.c3767665149@nixpkgs.nixlore.dev>
In-Reply-To: <481432@nixpkgs.nixlore.dev>
References: <481432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481432#issuecomment-3767665149
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-481432-to-release-25.11 origin/release-25.11
cd .worktree/backport-481432-to-release-25.11
git switch --create backport-481432-to-release-25.11
git cherry-pick -x 33bff8b6c55dccfca8ed474d1bfbc458589dc8c1
```
