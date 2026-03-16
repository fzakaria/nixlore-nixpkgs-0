From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigenwallet: 3.6.6 -> 3.6.7
Date: Mon, 16 Mar 2026 12:40:48 +0000
Message-ID: <484820.c4067379270@nixpkgs.nixlore.dev>
In-Reply-To: <484820@nixpkgs.nixlore.dev>
References: <484820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484820#issuecomment-4067379270
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-484820-to-release-25.11 origin/release-25.11
cd .worktree/backport-484820-to-release-25.11
git switch --create backport-484820-to-release-25.11
git cherry-pick -x 91a2c7523078d1703fea6d973e4a7268face242d
```
