From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tui-journal: 0.16.0 -> 0.16.1
Date: Tue, 29 Jul 2025 11:35:58 +0000
Message-ID: <429129.c3132060260@nixpkgs.nixlore.dev>
In-Reply-To: <429129@nixpkgs.nixlore.dev>
References: <429129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429129#issuecomment-3132060260
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-429129-to-release-25.05 origin/release-25.05
cd .worktree/backport-429129-to-release-25.05
git switch --create backport-429129-to-release-25.05
git cherry-pick -x b45665ef20c4101a4d5f0a9b95bee9e14a213b25 f463fe3071138d58c06a06e2cad38044d08acbea
```
