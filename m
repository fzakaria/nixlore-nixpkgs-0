From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] extra-container: 0.14 -> 0.17, new maintainer, new repo
Date: Fri, 16 Oct 2026 06:48:41 +0000
Message-ID: <573790.c6209818230@nixpkgs.nixlore.dev>
In-Reply-To: <573790@nixpkgs.nixlore.dev>
References: <573790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573790#issuecomment-6209818230
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-573790-to-release-26.05 origin/release-26.05
cd .worktree/backport-573790-to-release-26.05
git switch --create backport-573790-to-release-26.05
git cherry-pick -x 64388c13f9ba419c28bb5e0683a3f2442bfb446a 409fd4d377a0c5a8c466b449f97ba1999201a22f 0573f5b6c859a32deb3cf6e3bbcafab811544a26 8378b5af6db0977059579a46978a46de402cecc8 4f3b455404121e1b6875622fa18c491f20546bc3
```
