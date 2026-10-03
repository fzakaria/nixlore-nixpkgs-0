From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pgvector: 0.8.6 -> 0.8.7
Date: Sat, 03 Oct 2026 16:04:34 +0000
Message-ID: <569317.c5970874453@nixpkgs.nixlore.dev>
In-Reply-To: <569317@nixpkgs.nixlore.dev>
References: <569317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569317#issuecomment-5970874453
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-569317-to-release-26.05 origin/release-26.05
cd .worktree/backport-569317-to-release-26.05
git switch --create backport-569317-to-release-26.05
git cherry-pick -x 972df9c99e72b306584a7055fa20d21a4130692d
```
