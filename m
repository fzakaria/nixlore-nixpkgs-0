From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.linux-builder: bind QEMU SSH forwarding to loopback
Date: Mon, 02 Nov 2026 14:59:35 +0000
Message-ID: <582263.c6580365519@nixpkgs.nixlore.dev>
In-Reply-To: <582263@nixpkgs.nixlore.dev>
References: <582263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582263#issuecomment-6580365519
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-582263-to-release-26.05 origin/release-26.05
cd .worktree/backport-582263-to-release-26.05
git switch --create backport-582263-to-release-26.05
git cherry-pick -x 010660524cf5cc9dabc28197e81ac6d56d6d7c91
```
