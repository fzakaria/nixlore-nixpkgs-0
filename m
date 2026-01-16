From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove optional builtins prefixes from prelude functions
Date: Fri, 16 Jan 2026 11:31:04 +0000
Message-ID: <447403.c3759626667@nixpkgs.nixlore.dev>
In-Reply-To: <447403@nixpkgs.nixlore.dev>
References: <447403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447403#issuecomment-3759626667
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-447403-to-release-25.11 origin/release-25.11
cd .worktree/backport-447403-to-release-25.11
git switch --create backport-447403-to-release-25.11
git cherry-pick -x a2ed7e8d882c2b9deba7b7c2cc8e1a97b29aa415
```
