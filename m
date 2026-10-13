From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: 1.10.1 -> 1.11.0
Date: Tue, 13 Oct 2026 09:13:10 +0000
Message-ID: <573299.c6142269494@nixpkgs.nixlore.dev>
In-Reply-To: <573299@nixpkgs.nixlore.dev>
References: <573299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573299#issuecomment-6142269494
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-573299-to-release-26.05 origin/release-26.05
cd .worktree/backport-573299-to-release-26.05
git switch --create backport-573299-to-release-26.05
git cherry-pick -x 65f27e0c6fb397f1e6697e289cebb931221c5efa
```
