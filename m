From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grocy: 4.5.0 -> 4.6.0
Date: Tue, 17 Mar 2026 15:45:53 +0000
Message-ID: <497612.c4075984931@nixpkgs.nixlore.dev>
In-Reply-To: <497612@nixpkgs.nixlore.dev>
References: <497612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497612#issuecomment-4075984931
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-497612-to-release-25.11 origin/release-25.11
cd .worktree/backport-497612-to-release-25.11
git switch --create backport-497612-to-release-25.11
git cherry-pick -x e99cf9c117d673913331eb37b71f690cad5b1884 7f5ae56a4bc9da4428ea84cbf4bcaa9f51bf8976
```
