From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rqbit: init service module
Date: Sat, 24 Jan 2026 19:47:02 +0000
Message-ID: <483071.c3795412215@nixpkgs.nixlore.dev>
In-Reply-To: <483071@nixpkgs.nixlore.dev>
References: <483071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483071#issuecomment-3795412215
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-483071-to-release-25.11 origin/release-25.11
cd .worktree/backport-483071-to-release-25.11
git switch --create backport-483071-to-release-25.11
git cherry-pick -x 084807da0fbd386a82c4d49c0e23129557bb5a0b
```
