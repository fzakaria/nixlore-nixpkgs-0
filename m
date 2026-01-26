From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: 1.33.3 -> 1.34.0
Date: Mon, 26 Jan 2026 05:57:21 +0000
Message-ID: <475276.c3798002085@nixpkgs.nixlore.dev>
In-Reply-To: <475276@nixpkgs.nixlore.dev>
References: <475276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475276#issuecomment-3798002085
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-475276-to-release-25.11 origin/release-25.11
cd .worktree/backport-475276-to-release-25.11
git switch --create backport-475276-to-release-25.11
git cherry-pick -x 362671bc642f185e8c964dcd2c34686071d2acb9
```
