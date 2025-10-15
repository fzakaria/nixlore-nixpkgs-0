From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.88.3 -> 1.88.4
Date: Wed, 15 Oct 2025 19:12:34 +0000
Message-ID: <452121.c3407897711@nixpkgs.nixlore.dev>
In-Reply-To: <452121@nixpkgs.nixlore.dev>
References: <452121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452121#issuecomment-3407897711
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-452121-to-release-25.05 origin/release-25.05
cd .worktree/backport-452121-to-release-25.05
git switch --create backport-452121-to-release-25.05
git cherry-pick -x 2d3f530b7061ba9983cc8c2f5fe2d51113cfea0e
```
