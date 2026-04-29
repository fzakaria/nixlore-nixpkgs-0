From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: 15.0.0 -> 15.0.1
Date: Wed, 29 Apr 2026 15:37:58 +0000
Message-ID: <514734.c4345234784@nixpkgs.nixlore.dev>
In-Reply-To: <514734@nixpkgs.nixlore.dev>
References: <514734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514734#issuecomment-4345234784
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-514734-to-release-25.11 origin/release-25.11
cd .worktree/backport-514734-to-release-25.11
git switch --create backport-514734-to-release-25.11
git cherry-pick -x cd79a66fa1eec5b70e6e5105e4aeb57f0d4b9660
```
