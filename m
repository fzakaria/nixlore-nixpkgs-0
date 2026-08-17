From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] discourse: 2026.1.4 -> 2026.7.1
Date: Mon, 17 Aug 2026 09:23:18 +0000
Message-ID: <548675.c5314199467@nixpkgs.nixlore.dev>
In-Reply-To: <548675@nixpkgs.nixlore.dev>
References: <548675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548675#issuecomment-5314199467
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-548675-to-release-26.05 origin/release-26.05
cd .worktree/backport-548675-to-release-26.05
git switch --create backport-548675-to-release-26.05
git cherry-pick -x b94714baca7c4853c012e947d137f32e46c6e10b 3bf11276482378cdeabf2cb2caabffb8c3a5e33a 7191c8573c036c73af0193ed94ec60ca2e95666e
```
