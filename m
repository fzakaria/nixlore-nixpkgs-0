From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-development: 0.0.92 -> 0.0.93
Date: Tue, 02 Dec 2025 12:49:55 +0000
Message-ID: <466989.c3601870879@nixpkgs.nixlore.dev>
In-Reply-To: <466989@nixpkgs.nixlore.dev>
References: <466989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466989#issuecomment-3601870879
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-466989-to-release-25.05 origin/release-25.05
cd .worktree/backport-466989-to-release-25.05
git switch --create backport-466989-to-release-25.05
git cherry-pick -x fce4b3960781575e94c663da2118827abaf60225
```
