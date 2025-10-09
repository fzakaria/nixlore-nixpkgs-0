From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.17.2 -> 0.18.2
Date: Thu, 09 Oct 2025 15:59:04 +0000
Message-ID: <450178.c3386457766@nixpkgs.nixlore.dev>
In-Reply-To: <450178@nixpkgs.nixlore.dev>
References: <450178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450178#issuecomment-3386457766
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-450178-to-release-25.05 origin/release-25.05
cd .worktree/backport-450178-to-release-25.05
git switch --create backport-450178-to-release-25.05
git cherry-pick -x 79119c884ff48ed3f127691805a4df647b3157e9
```
