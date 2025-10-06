From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: 1.104.16282 -> 1.104.36664
Date: Mon, 06 Oct 2025 19:53:17 +0000
Message-ID: <449203.c3373731169@nixpkgs.nixlore.dev>
In-Reply-To: <449203@nixpkgs.nixlore.dev>
References: <449203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449203#issuecomment-3373731169
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-449203-to-release-25.05 origin/release-25.05
cd .worktree/backport-449203-to-release-25.05
git switch --create backport-449203-to-release-25.05
git cherry-pick -x e859ed8edead2ecd8832ab81bd19f595502dbd07
```
