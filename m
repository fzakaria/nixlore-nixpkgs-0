From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk17: 17.0.17+8 -> 17.0.17+10
Date: Wed, 29 Oct 2025 08:38:22 +0000
Message-ID: <455588.c3460380376@nixpkgs.nixlore.dev>
In-Reply-To: <455588@nixpkgs.nixlore.dev>
References: <455588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455588#issuecomment-3460380376
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-455588-to-release-25.05 origin/release-25.05
cd .worktree/backport-455588-to-release-25.05
git switch --create backport-455588-to-release-25.05
git cherry-pick -x 5dc74d8951a2294aef6e2710edbfafdcf20b1ccf
```
