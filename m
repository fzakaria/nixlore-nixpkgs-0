From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin{,-web}: 10.11.8 -> 10.11.10
Date: Mon, 25 May 2026 09:14:04 +0000
Message-ID: <523908.c4533073783@nixpkgs.nixlore.dev>
In-Reply-To: <523908@nixpkgs.nixlore.dev>
References: <523908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523908#issuecomment-4533073783
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-523908-to-release-25.11 origin/release-25.11
cd .worktree/backport-523908-to-release-25.11
git switch --create backport-523908-to-release-25.11
git cherry-pick -x de7a08e42e79ae83656710b4a065ae738025f1db
```
