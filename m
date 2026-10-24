From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: 0.29.5 -> 0.29.6
Date: Sat, 24 Oct 2026 22:41:29 +0000
Message-ID: <578467.c6390453518@nixpkgs.nixlore.dev>
In-Reply-To: <578467@nixpkgs.nixlore.dev>
References: <578467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578467#issuecomment-6390453518
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-578467-to-release-26.05 origin/release-26.05
cd .worktree/backport-578467-to-release-26.05
git switch --create backport-578467-to-release-26.05
git cherry-pick -x 8544a89fdbf2cf0ad9da7a6cfb02e4b28c2c3a86
```
