From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.145.0 -> 1.146.0
Date: Wed, 28 Jan 2026 17:43:29 +0000
Message-ID: <484430.c3812829263@nixpkgs.nixlore.dev>
In-Reply-To: <484430@nixpkgs.nixlore.dev>
References: <484430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484430#issuecomment-3812829263
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-484430-to-release-25.11 origin/release-25.11
cd .worktree/backport-484430-to-release-25.11
git switch --create backport-484430-to-release-25.11
git cherry-pick -x 6736c5e9d4cd1b7253386e1bf1e3224d8f01b9c8
```
