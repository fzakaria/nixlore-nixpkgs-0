From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fix hardware-accelerated and DMABUF screen sharing
Date: Mon, 03 Aug 2026 00:07:41 +0000
Message-ID: <530836.c5161003912@nixpkgs.nixlore.dev>
In-Reply-To: <530836@nixpkgs.nixlore.dev>
References: <530836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530836#issuecomment-5161003912
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-530836-to-release-26.05 origin/release-26.05
cd .worktree/backport-530836-to-release-26.05
git switch --create backport-530836-to-release-26.05
git cherry-pick -x 36e2217e8c30e59f1708e44df9bf00c31565e476
```
