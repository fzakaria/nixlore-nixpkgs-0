From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] send: use nodejs_22
Date: Mon, 04 May 2026 15:17:52 +0000
Message-ID: <515607.c4372221336@nixpkgs.nixlore.dev>
In-Reply-To: <515607@nixpkgs.nixlore.dev>
References: <515607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515607#issuecomment-4372221336
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-515607-to-release-25.11 origin/release-25.11
cd .worktree/backport-515607-to-release-25.11
git switch --create backport-515607-to-release-25.11
git cherry-pick -x ff4cd7e1d7364812ef29bf1ce0f20b561a78177c
```
