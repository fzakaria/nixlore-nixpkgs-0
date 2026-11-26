From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: signal nginx through systemd after log rotation
Date: Thu, 26 Nov 2026 16:36:19 +0000
Message-ID: <592147.c7197862871@nixpkgs.nixlore.dev>
In-Reply-To: <592147@nixpkgs.nixlore.dev>
References: <592147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592147#issuecomment-7197862871
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-592147-to-release-26.05 origin/release-26.05
cd .worktree/backport-592147-to-release-26.05
git switch --create backport-592147-to-release-26.05
git cherry-pick -x 2f26329e01f9af326eaf8e117766931f05f84531
```
