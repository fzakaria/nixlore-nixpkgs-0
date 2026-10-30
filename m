From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] artalk: switch to finalAttrs; 2.9.1 -> 2.10.0
Date: Fri, 30 Oct 2026 06:08:37 +0000
Message-ID: <545556.c6516237904@nixpkgs.nixlore.dev>
In-Reply-To: <545556@nixpkgs.nixlore.dev>
References: <545556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545556#issuecomment-6516237904
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-545556-to-release-26.05 origin/release-26.05
cd .worktree/backport-545556-to-release-26.05
git switch --create backport-545556-to-release-26.05
git cherry-pick -x b06abb1a820ccb5e60df1817473e9e6c7be51cc4 ee9841f756ac59007372720e336c75708829badb
```
