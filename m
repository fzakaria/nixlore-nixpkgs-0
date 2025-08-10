From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openxr-loader: 1.1.49 -> 1.1.50
Date: Sun, 10 Aug 2025 11:37:05 +0000
Message-ID: <429453.c3172566215@nixpkgs.nixlore.dev>
In-Reply-To: <429453@nixpkgs.nixlore.dev>
References: <429453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429453#issuecomment-3172566215
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-429453-to-release-25.05 origin/release-25.05
cd .worktree/backport-429453-to-release-25.05
git switch --create backport-429453-to-release-25.05
git cherry-pick -x 643032ea4fdfc92b01d20826e04abecfb4592adb
```
