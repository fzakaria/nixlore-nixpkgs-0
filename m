From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.Imager: 1.035 -> 1.036
Date: Sat, 19 Sep 2026 14:54:00 +0000
Message-ID: <564602.c5742831869@nixpkgs.nixlore.dev>
In-Reply-To: <564602@nixpkgs.nixlore.dev>
References: <564602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564602#issuecomment-5742831869
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-564602-to-release-26.05 origin/release-26.05
cd .worktree/backport-564602-to-release-26.05
git switch --create backport-564602-to-release-26.05
git cherry-pick -x d8dd975893c7741a80d728a9d2fc11f37ca6e911
```
