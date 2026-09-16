From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp: 3.2.4 -> 3.2.6
Date: Wed, 16 Sep 2026 11:21:01 +0000
Message-ID: <562061.c5696617285@nixpkgs.nixlore.dev>
In-Reply-To: <562061@nixpkgs.nixlore.dev>
References: <562061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562061#issuecomment-5696617285
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-562061-to-release-26.05 origin/release-26.05
cd .worktree/backport-562061-to-release-26.05
git switch --create backport-562061-to-release-26.05
git cherry-pick -x 467d52896947cb37996f4fe14f297328f448c68a
```
