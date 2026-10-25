From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nomachine-client: 9.5.7 -> 10.2.3
Date: Sun, 25 Oct 2026 19:25:35 +0000
Message-ID: <573400.c6402105888@nixpkgs.nixlore.dev>
In-Reply-To: <573400@nixpkgs.nixlore.dev>
References: <573400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573400#issuecomment-6402105888
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-573400-to-release-26.05 origin/release-26.05
cd .worktree/backport-573400-to-release-26.05
git switch --create backport-573400-to-release-26.05
git cherry-pick -x 082c21a85b0d5020170bad46674dd1da49c00dec 8bc17b75fe0f78e2118054d340f205ab0053cd42
```
