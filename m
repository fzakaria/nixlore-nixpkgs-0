From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duplicati: 2.3.0.3 -> 2.3.0.4
Date: Mon, 13 Jul 2026 13:38:44 +0000
Message-ID: <541403.c4958544391@nixpkgs.nixlore.dev>
In-Reply-To: <541403@nixpkgs.nixlore.dev>
References: <541403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541403#issuecomment-4958544391
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-541403-to-release-26.05 origin/release-26.05
cd .worktree/backport-541403-to-release-26.05
git switch --create backport-541403-to-release-26.05
git cherry-pick -x b5e311369cc4f25121b95128262aa900c4d26154
```
