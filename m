From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django_5: 5.2.12 -> 5.2.13
Date: Tue, 07 Apr 2026 18:08:48 +0000
Message-ID: <507660.c4201211598@nixpkgs.nixlore.dev>
In-Reply-To: <507660@nixpkgs.nixlore.dev>
References: <507660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507660#issuecomment-4201211598
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-507660-to-release-25.11 origin/release-25.11
cd .worktree/backport-507660-to-release-25.11
git switch --create backport-507660-to-release-25.11
git cherry-pick -x f9d16a620047fe084ae07857ddc50656867ee468
```
