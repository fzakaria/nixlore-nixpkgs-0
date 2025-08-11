From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: 1.4.0 -> 1.4.1
Date: Mon, 11 Aug 2025 09:28:30 +0000
Message-ID: <431192.c3173934053@nixpkgs.nixlore.dev>
In-Reply-To: <431192@nixpkgs.nixlore.dev>
References: <431192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431192#issuecomment-3173934053
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-431192-to-release-25.05 origin/release-25.05
cd .worktree/backport-431192-to-release-25.05
git switch --create backport-431192-to-release-25.05
git cherry-pick -x 42b73d667f04a4464fb923e2428f78fe5b1e6393
```
