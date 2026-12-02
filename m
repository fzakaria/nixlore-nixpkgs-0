From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] digikam: 9.1.0 -> 9.2.0
Date: Wed, 02 Dec 2026 14:09:53 +0000
Message-ID: <593786.c7348092784@nixpkgs.nixlore.dev>
In-Reply-To: <593786@nixpkgs.nixlore.dev>
References: <593786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593786#issuecomment-7348092784
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-593786-to-release-26.05 origin/release-26.05
cd .worktree/backport-593786-to-release-26.05
git switch --create backport-593786-to-release-26.05
git cherry-pick -x 5fe3a9a7862adc464d3dad015464e877f366285c 54705d1748800572a508d3b78f36eb82a8b37143
```
