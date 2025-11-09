From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-channel: default to channels.nixos.org
Date: Sun, 09 Nov 2025 14:02:57 +0000
Message-ID: <460057.c3508386013@nixpkgs.nixlore.dev>
In-Reply-To: <460057@nixpkgs.nixlore.dev>
References: <460057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460057#issuecomment-3508386013
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-460057-to-release-25.05 origin/release-25.05
cd .worktree/backport-460057-to-release-25.05
git switch --create backport-460057-to-release-25.05
git cherry-pick -x 5d858facb2af0b04c90ab65cd1c72bb553bdcd45
```
