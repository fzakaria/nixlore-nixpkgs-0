From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipa: install shells into well-known paths
Date: Fri, 21 Nov 2025 20:08:02 +0000
Message-ID: <448947.c3564436693@nixpkgs.nixlore.dev>
In-Reply-To: <448947@nixpkgs.nixlore.dev>
References: <448947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448947#issuecomment-3564436693
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-448947-to-release-25.05 origin/release-25.05
cd .worktree/backport-448947-to-release-25.05
git switch --create backport-448947-to-release-25.05
git cherry-pick -x 9d1b6f667452f30cdc11a617b758102750198c96
```
