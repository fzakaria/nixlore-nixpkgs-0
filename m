From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocket-casts: 0.10.5 -> 0.11.0
Date: Fri, 24 Oct 2025 13:46:05 +0000
Message-ID: <452279.c3443246443@nixpkgs.nixlore.dev>
In-Reply-To: <452279@nixpkgs.nixlore.dev>
References: <452279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452279#issuecomment-3443246443
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-452279-to-release-25.05 origin/release-25.05
cd .worktree/backport-452279-to-release-25.05
git switch --create backport-452279-to-release-25.05
git cherry-pick -x f3ebfd40852c3c8acef193672128d254c64f0d52
```
