From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii: 6.4.14 -> 6.4.22
Date: Tue, 24 Feb 2026 14:20:20 +0000
Message-ID: <491975.c3952278330@nixpkgs.nixlore.dev>
In-Reply-To: <491975@nixpkgs.nixlore.dev>
References: <491975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491975#issuecomment-3952278330
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-491975-to-release-25.11 origin/release-25.11
cd .worktree/backport-491975-to-release-25.11
git switch --create backport-491975-to-release-25.11
git cherry-pick -x 9487e9d572150a8236105930d7c83d5d0fd33c63
```
