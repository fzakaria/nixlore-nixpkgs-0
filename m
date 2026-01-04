From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grunt-cli: init at 1.5.0, nodePackages.grunt-cli: drop
Date: Sun, 04 Jan 2026 18:35:25 +0000
Message-ID: <472069.c3708319582@nixpkgs.nixlore.dev>
In-Reply-To: <472069@nixpkgs.nixlore.dev>
References: <472069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472069#issuecomment-3708319582
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-472069-to-release-25.11 origin/release-25.11
cd .worktree/backport-472069-to-release-25.11
git switch --create backport-472069-to-release-25.11
git cherry-pick -x 393f9d3a55af6034245e22346c6a53f840a6749c 0b43bebbdb10beedb6e6457df964249d1456e81d 158fc4d1067c7e825fc9803a981e3acc2f4845fa
```
