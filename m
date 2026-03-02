From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bird3: 3.1.4 -> 3.2.0
Date: Mon, 02 Mar 2026 00:31:24 +0000
Message-ID: <476722.c3981410510@nixpkgs.nixlore.dev>
In-Reply-To: <476722@nixpkgs.nixlore.dev>
References: <476722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476722#issuecomment-3981410510
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-476722-to-release-25.11 origin/release-25.11
cd .worktree/backport-476722-to-release-25.11
git switch --create backport-476722-to-release-25.11
git cherry-pick -x 65f9e68a0690597ec29eaea2a7674cf804c5d06a
```
