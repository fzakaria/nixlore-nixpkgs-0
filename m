From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rura: 1.7.0 -> 1.9.0
Date: Tue, 14 Jul 2026 16:04:34 +0000
Message-ID: <541769.c4971316978@nixpkgs.nixlore.dev>
In-Reply-To: <541769@nixpkgs.nixlore.dev>
References: <541769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541769#issuecomment-4971316978
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-541769-to-release-26.05 origin/release-26.05
cd .worktree/backport-541769-to-release-26.05
git switch --create backport-541769-to-release-26.05
git cherry-pick -x b46aaf85f332c70aea298c2546bc98475b6d997a
```
