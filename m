From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2026-01-30
Date: Sat, 31 Jan 2026 15:26:59 +0000
Message-ID: <485381.c3828711875@nixpkgs.nixlore.dev>
In-Reply-To: <485381@nixpkgs.nixlore.dev>
References: <485381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485381#issuecomment-3828711875
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-485381-to-release-25.11 origin/release-25.11
cd .worktree/backport-485381-to-release-25.11
git switch --create backport-485381-to-release-25.11
git cherry-pick -x ea4dc72a026a0c27e50ea0007b4a08777566e8c6 ee4fd6f530f3c700420b80714776fc619da82ab3
```
