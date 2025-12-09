From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prek: 0.2.19 -> 0.2.20
Date: Tue, 09 Dec 2025 22:09:14 +0000
Message-ID: <469100.c3634494292@nixpkgs.nixlore.dev>
In-Reply-To: <469100@nixpkgs.nixlore.dev>
References: <469100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469100#issuecomment-3634494292
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-469100-to-release-25.11 origin/release-25.11
cd .worktree/backport-469100-to-release-25.11
git switch --create backport-469100-to-release-25.11
git cherry-pick -x ec1b5152903efcb69d2994acfe6a7bf5599c0e72
```
