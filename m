From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: 2.7.10 -> 2.7.11
Date: Mon, 24 Nov 2025 17:41:57 +0000
Message-ID: <464433.c3571988123@nixpkgs.nixlore.dev>
In-Reply-To: <464433@nixpkgs.nixlore.dev>
References: <464433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464433#issuecomment-3571988123
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-464433-to-release-25.05 origin/release-25.05
cd .worktree/backport-464433-to-release-25.05
git switch --create backport-464433-to-release-25.05
git cherry-pick -x a5385f682070560788549d560dd1b6b1ac3d236d 9b3203f7991f1bb4a8508efa134cfb5d69830974
```
