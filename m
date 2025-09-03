From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages: fix some eval issues
Date: Wed, 03 Sep 2025 07:22:34 +0000
Message-ID: <437201.c3248006681@nixpkgs.nixlore.dev>
In-Reply-To: <437201@nixpkgs.nixlore.dev>
References: <437201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437201#issuecomment-3248006681
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-437201-to-release-25.05 origin/release-25.05
cd .worktree/backport-437201-to-release-25.05
git switch --create backport-437201-to-release-25.05
git cherry-pick -x 9494f24765d6f69de6e6bc9a030acebd8195462e 6eec03acff37b43a7b4da3bac4dcde5f759a7f66 ab0b16dd05b55be93a259d16118578257784208a
```
