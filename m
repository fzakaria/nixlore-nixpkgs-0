From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-zsh-completions: 0.5.1 -> 0.5.1-unstable-2025-12-12
Date: Sun, 01 Mar 2026 12:34:13 +0000
Message-ID: <469493.c3979877295@nixpkgs.nixlore.dev>
In-Reply-To: <469493@nixpkgs.nixlore.dev>
References: <469493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469493#issuecomment-3979877295
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-469493-to-release-25.11 origin/release-25.11
cd .worktree/backport-469493-to-release-25.11
git switch --create backport-469493-to-release-25.11
git cherry-pick -x a41ebf76f2d90b8ac6c3f6b7f8a770a681d6202a b76a0a364c3e282fb930633b0c0ea99faf993a6f 70f46016271d1b5dbc048410d6babebbcbd35e91
```
