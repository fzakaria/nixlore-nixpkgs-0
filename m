From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archisteamfarm: 6.3.9.6 -> 6.3.10.3
Date: Tue, 03 Nov 2026 01:13:38 +0000
Message-ID: <569628.c6592760297@nixpkgs.nixlore.dev>
In-Reply-To: <569628@nixpkgs.nixlore.dev>
References: <569628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569628#issuecomment-6592760297
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-569628-to-release-26.05 origin/release-26.05
cd .worktree/backport-569628-to-release-26.05
git switch --create backport-569628-to-release-26.05
git cherry-pick -x 4f501d287b65865736c36e0245280b0ec7081fb1
```
