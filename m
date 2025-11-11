From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yq-go: fix cross-compilation
Date: Tue, 11 Nov 2025 10:47:46 +0000
Message-ID: <460621.c3516260157@nixpkgs.nixlore.dev>
In-Reply-To: <460621@nixpkgs.nixlore.dev>
References: <460621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460621#issuecomment-3516260157
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-460621-to-release-25.05 origin/release-25.05
cd .worktree/backport-460621-to-release-25.05
git switch --create backport-460621-to-release-25.05
git cherry-pick -x 6f64c3e57659866603abb15d54411840c5e5039a
```
