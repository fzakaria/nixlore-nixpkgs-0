From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_9: init at 9.0
Date: Tue, 11 Aug 2026 05:24:27 +0000
Message-ID: <549282.c5249311533@nixpkgs.nixlore.dev>
In-Reply-To: <549282@nixpkgs.nixlore.dev>
References: <549282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549282#issuecomment-5249311533
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-549282-to-release-26.05 origin/release-26.05
cd .worktree/backport-549282-to-release-26.05
git switch --create backport-549282-to-release-26.05
git cherry-pick -x 6c619e9e6488af7096dd41d16094019eb4d820d9
```
