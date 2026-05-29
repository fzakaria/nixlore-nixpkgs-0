From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud32: 32.0.9 -> 32.0.10, nextcloud33: 33.0.3 -> 33.0.4
Date: Fri, 29 May 2026 15:30:00 +0000
Message-ID: <525420.c4576980682@nixpkgs.nixlore.dev>
In-Reply-To: <525420@nixpkgs.nixlore.dev>
References: <525420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525420#issuecomment-4576980682
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-525420-to-release-25.11 origin/release-25.11
cd .worktree/backport-525420-to-release-25.11
git switch --create backport-525420-to-release-25.11
git cherry-pick -x 968ba198fe64b7808bc87330ed816ebe07f7c599 f3747784000051724b83430cce2c3535973a34c1 b5ea2fd1b0cce6b7a408341202922bb4a237f8ca 0aabcea9df3345fb2d762adc7528d73b1fcbdc86
```
