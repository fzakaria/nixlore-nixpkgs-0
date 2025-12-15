From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang_26: 26.2.5.15 -> 26.2.5.16, erlang_27: 27.3.4.4 -> 27.3.4.5
Date: Mon, 15 Dec 2025 16:09:09 +0000
Message-ID: <459758.c3656453074@nixpkgs.nixlore.dev>
In-Reply-To: <459758@nixpkgs.nixlore.dev>
References: <459758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459758#issuecomment-3656453074
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-459758-to-release-25.05 origin/release-25.05
cd .worktree/backport-459758-to-release-25.05
git switch --create backport-459758-to-release-25.05
git cherry-pick -x 21861636298936d3c72b913c7a2cbc12910a5f37 841fb3a98c55ce90cab95852daa2d03816ee256b
```
