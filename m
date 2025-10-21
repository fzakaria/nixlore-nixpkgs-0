From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 1.7.38 -> 1.7.52
Date: Tue, 21 Oct 2025 15:21:44 +0000
Message-ID: <453802.c3427237624@nixpkgs.nixlore.dev>
In-Reply-To: <453802@nixpkgs.nixlore.dev>
References: <453802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453802#issuecomment-3427237624
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-453802-to-release-25.05 origin/release-25.05
cd .worktree/backport-453802-to-release-25.05
git switch --create backport-453802-to-release-25.05
git cherry-pick -x 478092acd73a7f35b7fac3fbd4808bf4d6763462
```
