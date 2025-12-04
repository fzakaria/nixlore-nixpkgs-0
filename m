From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easyeffects: 8.0.5 -> 8.0.6
Date: Thu, 04 Dec 2025 02:13:11 +0000
Message-ID: <467642.c3609682205@nixpkgs.nixlore.dev>
In-Reply-To: <467642@nixpkgs.nixlore.dev>
References: <467642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467642#issuecomment-3609682205
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-467642-to-release-25.11 origin/release-25.11
cd .worktree/backport-467642-to-release-25.11
git switch --create backport-467642-to-release-25.11
git cherry-pick -x fbe043d2c84b842d5073bb8ebb65b5ca1a016bfb f9a5d8e86e3496dc4dfe9c604abf3757b6447702
```
