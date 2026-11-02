From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vaultwarden: 1.37.4 -> 1.37.5
Date: Mon, 02 Nov 2026 01:34:52 +0000
Message-ID: <581979.c6566976712@nixpkgs.nixlore.dev>
In-Reply-To: <581979@nixpkgs.nixlore.dev>
References: <581979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581979#issuecomment-6566976712
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-581979-to-release-26.05 origin/release-26.05
cd .worktree/backport-581979-to-release-26.05
git switch --create backport-581979-to-release-26.05
git cherry-pick -x 224e5a3d70c79442a94d16352f55fb28f0025744 f46314fc5d79090b449713f707de3583f5e9efde
```
