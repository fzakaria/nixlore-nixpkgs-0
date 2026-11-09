From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] radicle-httpd: 0.30.0 -> 0.31.0, enable structuredAttrs; radicle-explorer: 0-unstable-2026-10-29 -> 0-unstable-2026-11-09
Date: Mon, 09 Nov 2026 14:15:29 +0000
Message-ID: <585468.c6742236774@nixpkgs.nixlore.dev>
In-Reply-To: <585468@nixpkgs.nixlore.dev>
References: <585468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585468#issuecomment-6742236774
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-585468-to-release-26.05 origin/release-26.05
cd .worktree/backport-585468-to-release-26.05
git switch --create backport-585468-to-release-26.05
git cherry-pick -x a2dd8af2ac7771afb867b72b69b36df452b4cce7 6cc2d598c481cbf55e9bf5e3222dc5a9b11c1e39 79bbd5294602898ba7fd7689eed3bc59550a3fa1
```
