From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ifstate: wait for udev to settle
Date: Fri, 21 Nov 2025 20:07:16 +0000
Message-ID: <460075.c3564434491@nixpkgs.nixlore.dev>
In-Reply-To: <460075@nixpkgs.nixlore.dev>
References: <460075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460075#issuecomment-3564434491
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-460075-to-release-25.05 origin/release-25.05
cd .worktree/backport-460075-to-release-25.05
git switch --create backport-460075-to-release-25.05
git cherry-pick -x 3e3c37a7dcfc0ee5f1ea89d1ead1fedc9f230c01
```
