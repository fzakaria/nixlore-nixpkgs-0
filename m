From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mcp-server-*: bumps
Date: Wed, 25 Nov 2026 10:32:33 +0000
Message-ID: <590068.c7159838383@nixpkgs.nixlore.dev>
In-Reply-To: <590068@nixpkgs.nixlore.dev>
References: <590068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590068#issuecomment-7159838383
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-590068-to-release-26.05 origin/release-26.05
cd .worktree/backport-590068-to-release-26.05
git switch --create backport-590068-to-release-26.05
git cherry-pick -x 3ae46d7f8ecfa50625ad5ee100afd6a9ba382e9e 3b2d19a6ffd60ab98f5b593ab7f6f6e91404db03 b959dae3226bafbdde0013926d7b3ddc15724660 77f6694ee84de54103bc1528daee7441e49f8d5f 38e22b4b8ec33d7f669368ece718e515b18b239a 3b470f179f835b6c6c6f8da548f44a14e3309e7a
```
