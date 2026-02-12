From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] js8call: replace with js8call-improved
Date: Thu, 12 Feb 2026 07:29:52 +0000
Message-ID: <486609.c3889118596@nixpkgs.nixlore.dev>
In-Reply-To: <486609@nixpkgs.nixlore.dev>
References: <486609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486609#issuecomment-3889118596
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-486609-to-release-25.11 origin/release-25.11
cd .worktree/backport-486609-to-release-25.11
git switch --create backport-486609-to-release-25.11
git cherry-pick -x f2aea0cf53d4e8e19064adaa91f9692b1e3d568d d364ec7f991221977466aeec7776da0db3b468e7 389fddabdd6291096e9c7bec660cb68fc31c6502
```
