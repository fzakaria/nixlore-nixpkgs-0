From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: fix ReadWritePaths for acme-${domain}.service
Date: Fri, 16 Jan 2026 17:08:25 +0000
Message-ID: <473073.c3760996833@nixpkgs.nixlore.dev>
In-Reply-To: <473073@nixpkgs.nixlore.dev>
References: <473073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473073#issuecomment-3760996833
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-473073-to-release-25.11 origin/release-25.11
cd .worktree/backport-473073-to-release-25.11
git switch --create backport-473073-to-release-25.11
git cherry-pick -x c98cf6835b4f1e9aed4bfd0d3ac6143e2cbaaf11
```
