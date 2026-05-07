From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zabbix: 7.0.24 -> 7.0.25 + 7.4.8 -> 7.4.9
Date: Thu, 07 May 2026 12:29:17 +0000
Message-ID: <510827.c4397098424@nixpkgs.nixlore.dev>
In-Reply-To: <510827@nixpkgs.nixlore.dev>
References: <510827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510827#issuecomment-4397098424
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-510827-to-release-25.11 origin/release-25.11
cd .worktree/backport-510827-to-release-25.11
git switch --create backport-510827-to-release-25.11
git cherry-pick -x c6a6551a50c3da328f1c7ff8d30abab8e5c26fec 1a816ef4bffbe5db98fdc0ce30d2b115abdc8331
```
