From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansible-lint: 25.6.1 -> 25.7.0
Date: Fri, 01 Aug 2025 21:34:40 +0000
Message-ID: <429747.c3145833466@nixpkgs.nixlore.dev>
In-Reply-To: <429747@nixpkgs.nixlore.dev>
References: <429747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429747#issuecomment-3145833466
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-429747-to-release-25.05 origin/release-25.05
cd .worktree/backport-429747-to-release-25.05
git switch --create backport-429747-to-release-25.05
git cherry-pick -x 0728b35da3b55bb9aee60868208f8d0f32614687
```
