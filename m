From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] andcli: 2.4.0 -> 2.4.1
Date: Tue, 16 Sep 2025 04:04:20 +0000
Message-ID: <442747.c3294842329@nixpkgs.nixlore.dev>
In-Reply-To: <442747@nixpkgs.nixlore.dev>
References: <442747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442747#issuecomment-3294842329
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-442747-to-release-25.05 origin/release-25.05
cd .worktree/backport-442747-to-release-25.05
git switch --create backport-442747-to-release-25.05
git cherry-pick -x 7e53099454fec85d576b7259c4284eb737cbf0d8
```
