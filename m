From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-vpn: 2026.2 -> 2026.3
Date: Tue, 16 Jun 2026 18:48:32 +0000
Message-ID: <532233.c4722208210@nixpkgs.nixlore.dev>
In-Reply-To: <532233@nixpkgs.nixlore.dev>
References: <532233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532233#issuecomment-4722208210
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-532233-to-release-25.11 origin/release-25.11
cd .worktree/backport-532233-to-release-25.11
git switch --create backport-532233-to-release-25.11
git cherry-pick -x 8fddae52a8f54f29594a2e68127f81d27d9b3c21
```
