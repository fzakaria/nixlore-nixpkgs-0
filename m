From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] actual-client: bump electron to v42
Date: Mon, 24 Aug 2026 14:46:23 +0000
Message-ID: <555167.c5396894915@nixpkgs.nixlore.dev>
In-Reply-To: <555167@nixpkgs.nixlore.dev>
References: <555167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555167#issuecomment-5396894915
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-555167-to-release-26.05 origin/release-26.05
cd .worktree/backport-555167-to-release-26.05
git switch --create backport-555167-to-release-26.05
git cherry-pick -x b1306cf97469580662922fe285a4dfbae0d21799 81cd7abc5d78e891a818a8f192b89e1b9d245f33
```
