From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-unwrapped: 143.0.1 -> 144.0.1
Date: Sun, 19 Oct 2025 21:02:26 +0000
Message-ID: <453592.c3419954971@nixpkgs.nixlore.dev>
In-Reply-To: <453592@nixpkgs.nixlore.dev>
References: <453592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453592#issuecomment-3419954971
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-453592-to-release-25.05 origin/release-25.05
cd .worktree/backport-453592-to-release-25.05
git switch --create backport-453592-to-release-25.05
git cherry-pick -x 00563071ee1b66b98f3d5b91497629c6f673a18d
```
