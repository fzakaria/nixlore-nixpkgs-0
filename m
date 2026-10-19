From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: simplify cargo dependency logic
Date: Mon, 19 Oct 2026 11:24:42 +0000
Message-ID: <573282.c6266078131@nixpkgs.nixlore.dev>
In-Reply-To: <573282@nixpkgs.nixlore.dev>
References: <573282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573282#issuecomment-6266078131
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-573282-to-release-26.05 origin/release-26.05
cd .worktree/backport-573282-to-release-26.05
git switch --create backport-573282-to-release-26.05
git cherry-pick -x 4215a96f5d605e114be1fea017ddc4a2eb6173e6
```
