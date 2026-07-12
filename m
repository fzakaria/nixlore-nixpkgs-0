From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-devedition-unwrapped: 152.0b3 -> 153.0b11
Date: Sun, 12 Jul 2026 20:34:53 +0000
Message-ID: <540902.c4952674883@nixpkgs.nixlore.dev>
In-Reply-To: <540902@nixpkgs.nixlore.dev>
References: <540902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540902#issuecomment-4952674883
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-540902-to-release-26.05 origin/release-26.05
cd .worktree/backport-540902-to-release-26.05
git switch --create backport-540902-to-release-26.05
git cherry-pick -x 0374b4e5acc7609fe2cd0a67e48826e709df64f6 37a224dda763d15bc86df354624ac3be835e3454
```
