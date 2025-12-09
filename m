From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fblog: 4.16.0 -> 4.17.0
Date: Tue, 09 Dec 2025 16:38:39 +0000
Message-ID: <467889.c3633197457@nixpkgs.nixlore.dev>
In-Reply-To: <467889@nixpkgs.nixlore.dev>
References: <467889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467889#issuecomment-3633197457
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-467889-to-release-25.05 origin/release-25.05
cd .worktree/backport-467889-to-release-25.05
git switch --create backport-467889-to-release-25.05
git cherry-pick -x 38331062de08cd1fa47e6f30fd8187e25f909fe9 cd52b4e7e557df395aaceaccb2b7ce2d133c030d 4cf69551d0a90759c4530a64079641954a05d0c3 e12c748a45b2f9e39c545f711bb7ea69a1ff8181
```
