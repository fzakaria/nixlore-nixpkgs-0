From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.githubkit: 0.13.3 -> 0.13.4
Date: Wed, 08 Oct 2025 08:04:22 +0000
Message-ID: <449774.c3380226289@nixpkgs.nixlore.dev>
In-Reply-To: <449774@nixpkgs.nixlore.dev>
References: <449774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449774#issuecomment-3380226289
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-449774-to-release-25.05 origin/release-25.05
cd .worktree/backport-449774-to-release-25.05
git switch --create backport-449774-to-release-25.05
git cherry-pick -x 41e7bdb51db2c47677fa9c1a9c412f0ed38d112e
```
