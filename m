From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strongswan: 6.0.4 -> 6.0.5
Date: Wed, 25 Mar 2026 22:59:52 +0000
Message-ID: <502782.c4130371438@nixpkgs.nixlore.dev>
In-Reply-To: <502782@nixpkgs.nixlore.dev>
References: <502782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502782#issuecomment-4130371438
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-502782-to-release-25.11 origin/release-25.11
cd .worktree/backport-502782-to-release-25.11
git switch --create backport-502782-to-release-25.11
git cherry-pick -x 0d9086bcac54f171d4b3aa35bafd7ece78747866 3dc24cae1ea6cc57edabdfb3860c69b6bff4be06
```
