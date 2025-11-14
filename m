From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ciscoPacketTracer{7,8}: mark as vulnerable
Date: Fri, 14 Nov 2025 08:53:50 +0000
Message-ID: <456622.c3531656700@nixpkgs.nixlore.dev>
In-Reply-To: <456622@nixpkgs.nixlore.dev>
References: <456622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456622#issuecomment-3531656700
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-456622-to-release-25.05 origin/release-25.05
cd .worktree/backport-456622-to-release-25.05
git switch --create backport-456622-to-release-25.05
git cherry-pick -x 6cfa812ea117c6dafd2fbf9926c745d8831cdd4f ae20dc63cd7cf23890cb16d3d39deaf1e1a55c4b
```
