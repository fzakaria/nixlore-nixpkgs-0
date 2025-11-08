From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Julia.withPackages improvements
Date: Sat, 08 Nov 2025 10:58:21 +0000
Message-ID: <433332.c3506441091@nixpkgs.nixlore.dev>
In-Reply-To: <433332@nixpkgs.nixlore.dev>
References: <433332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433332#issuecomment-3506441091
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-433332-to-release-25.05 origin/release-25.05
cd .worktree/backport-433332-to-release-25.05
git switch --create backport-433332-to-release-25.05
git cherry-pick -x 3274b12d482ee41222faa2c10cb8b95ab41a4136 7dfc1692c01d5ff80c4c4bc86e164c63172dd656 12182c9d0cf86199688157c385874303ab49aa55 338b5bde5de829a4d50ba1e94e821ec7d787272c
```
