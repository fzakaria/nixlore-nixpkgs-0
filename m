From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] awscli2: 2.30.6 -> 2.31.11
Date: Fri, 10 Oct 2025 09:39:20 +0000
Message-ID: <450333.c3389097137@nixpkgs.nixlore.dev>
In-Reply-To: <450333@nixpkgs.nixlore.dev>
References: <450333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450333#issuecomment-3389097137
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-450333-to-release-25.05 origin/release-25.05
cd .worktree/backport-450333-to-release-25.05
git switch --create backport-450333-to-release-25.05
git cherry-pick -x 7c72ea5aa33ccdd9502b418de8afc9d9574e7b49 7d7e01bc8e3d5c313d661f2202d4ea0b0a097b54
```
