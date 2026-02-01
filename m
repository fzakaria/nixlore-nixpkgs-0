From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama-cpu: 0.15.1 -> 0.15.2
Date: Sun, 01 Feb 2026 12:03:22 +0000
Message-ID: <484403.c3830950203@nixpkgs.nixlore.dev>
In-Reply-To: <484403@nixpkgs.nixlore.dev>
References: <484403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484403#issuecomment-3830950203
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-484403-to-release-25.11 origin/release-25.11
cd .worktree/backport-484403-to-release-25.11
git switch --create backport-484403-to-release-25.11
git cherry-pick -x 689d320173248b2b1a0f6717c0ccf9d4c785fa87
```
