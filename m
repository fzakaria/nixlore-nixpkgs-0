From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchPnpmDeps: fix reproducibility of pnpm v11 store index
Date: Mon, 25 May 2026 00:29:55 +0000
Message-ID: <522703.c4530672929@nixpkgs.nixlore.dev>
In-Reply-To: <522703@nixpkgs.nixlore.dev>
References: <522703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522703#issuecomment-4530672929
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-522703-to-release-26.05 origin/release-26.05
cd .worktree/backport-522703-to-release-26.05
git switch --create backport-522703-to-release-26.05
git cherry-pick -x f2ba699f37b4630d0502dfa024f3c1ffb2efab22 8255b29ce1198b4c2f432e483c59f215409852cb f09853e8b794e011bf2d24fef85a5cc0335a8911 6f776474958a15c60ba61c82772e71dc2f6d23ae
```
