From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: 26.4.2 -> 26.4.4
Date: Sat, 08 Nov 2025 16:31:18 +0000
Message-ID: <459561.c3506698231@nixpkgs.nixlore.dev>
In-Reply-To: <459561@nixpkgs.nixlore.dev>
References: <459561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459561#issuecomment-3506698231
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-459561-to-release-25.05 origin/release-25.05
cd .worktree/backport-459561-to-release-25.05
git switch --create backport-459561-to-release-25.05
git cherry-pick -x f4a361090874d0c57dbda0fe2f1fa9c347085b34
```
