From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: 1.31.6 -> 1.31.7
Date: Thu, 09 Oct 2025 13:51:13 +0000
Message-ID: <449170.c3385980219@nixpkgs.nixlore.dev>
In-Reply-To: <449170@nixpkgs.nixlore.dev>
References: <449170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449170#issuecomment-3385980219
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-449170-to-release-25.05 origin/release-25.05
cd .worktree/backport-449170-to-release-25.05
git switch --create backport-449170-to-release-25.05
git cherry-pick -x e84605aa55f52d201815a0843ff4d66bcde10ae9
```
