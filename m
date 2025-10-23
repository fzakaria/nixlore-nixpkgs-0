From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: update all plugins
Date: Thu, 23 Oct 2025 09:40:15 +0000
Message-ID: <453928.c3435998486@nixpkgs.nixlore.dev>
In-Reply-To: <453928@nixpkgs.nixlore.dev>
References: <453928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453928#issuecomment-3435998486
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-453928-to-release-25.05 origin/release-25.05
cd .worktree/backport-453928-to-release-25.05
git switch --create backport-453928-to-release-25.05
git cherry-pick -x cad32a24812b17a574b1ce57a7885dd4459f9f4a
```
