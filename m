From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang_28: 28.1 -> 28.1.1
Date: Tue, 21 Oct 2025 00:42:23 +0000
Message-ID: <453925.c3424251436@nixpkgs.nixlore.dev>
In-Reply-To: <453925@nixpkgs.nixlore.dev>
References: <453925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453925#issuecomment-3424251436
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-453925-to-release-25.05 origin/release-25.05
cd .worktree/backport-453925-to-release-25.05
git switch --create backport-453925-to-release-25.05
git cherry-pick -x 486002e08a07d1537d48c5d0028e9445a333b6df
```
