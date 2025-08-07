From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: 9.5.1 -> 9.5.4
Date: Thu, 07 Aug 2025 17:24:10 +0000
Message-ID: <431757.c3165113545@nixpkgs.nixlore.dev>
In-Reply-To: <431757@nixpkgs.nixlore.dev>
References: <431757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431757#issuecomment-3165113545
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-431757-to-release-25.05 origin/release-25.05
cd .worktree/backport-431757-to-release-25.05
git switch --create backport-431757-to-release-25.05
git cherry-pick -x ed6f6a1ca1ac5707695a56cb1312cc32247b9c75
```
