From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgadmin4: 9.14 -> 9.18
Date: Mon, 16 Nov 2026 12:29:39 +0000
Message-ID: <569309.c6916449409@nixpkgs.nixlore.dev>
In-Reply-To: <569309@nixpkgs.nixlore.dev>
References: <569309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569309#issuecomment-6916449409
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-569309-to-release-26.05 origin/release-26.05
cd .worktree/backport-569309-to-release-26.05
git switch --create backport-569309-to-release-26.05
git cherry-pick -x 358e8afb65e8a3084fb2767b8e9df185a0b89756 17e20b84b7344b7afd4fb2fc9a1d3cd4b80353fe
```
