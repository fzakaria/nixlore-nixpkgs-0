From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sigstore: 4.2.0 -> 4.5.1
Date: Wed, 28 Oct 2026 23:39:16 +0000
Message-ID: <580140.c6483598274@nixpkgs.nixlore.dev>
In-Reply-To: <580140@nixpkgs.nixlore.dev>
References: <580140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580140#issuecomment-6483598274
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-580140-to-release-26.05 origin/release-26.05
cd .worktree/backport-580140-to-release-26.05
git switch --create backport-580140-to-release-26.05
git cherry-pick -x 018fddc9b21745800c836c14056af9d3d293065a ec108e3a47dc0839baef21a938231eadbc2844df
```
