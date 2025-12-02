From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] efibooteditor: 1.5.3 -> 1.5.4
Date: Tue, 02 Dec 2025 12:08:54 +0000
Message-ID: <460740.c3601711668@nixpkgs.nixlore.dev>
In-Reply-To: <460740@nixpkgs.nixlore.dev>
References: <460740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460740#issuecomment-3601711668
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-460740-to-release-25.05 origin/release-25.05
cd .worktree/backport-460740-to-release-25.05
git switch --create backport-460740-to-release-25.05
git cherry-pick -x 78aad0acae919e05a80e97599db28ec6718c915e 82c689f134a42da6292f12eb157daca99ab44fad
```
