From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] librechat: 0.8.0 -> 0.8.4
Date: Mon, 23 Mar 2026 12:20:00 +0000
Message-ID: <497688.c4110209813@nixpkgs.nixlore.dev>
In-Reply-To: <497688@nixpkgs.nixlore.dev>
References: <497688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497688#issuecomment-4110209813
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-497688-to-release-25.11 origin/release-25.11
cd .worktree/backport-497688-to-release-25.11
git switch --create backport-497688-to-release-25.11
git cherry-pick -x 0a0dbe468f37618f918ff399f146581b9e4d2683 da5b151f79b40385006060781f266a6b7e19a912 95b9dc0e54811be395467ce54a7c75114b9d6207 0d96729ee4b876a2c28e5338e577d4ab18fb91d0 03ae70618aaeb9bb0ac34a8db65374f9db6c4a3e d0200948ee45b59d5bcb4fbd77c3996f58ea31cd 33492d7d3b880f0fe645902149b9d10977014299 58002df66d70afab3b0cf98bbe1a3b2c09902543
```
