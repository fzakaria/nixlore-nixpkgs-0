From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-140-unwrapped: 140.3.0esr -> 140.4.0esr
Date: Sun, 19 Oct 2025 22:49:10 +0000
Message-ID: <453615.c3420024165@nixpkgs.nixlore.dev>
In-Reply-To: <453615@nixpkgs.nixlore.dev>
References: <453615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453615#issuecomment-3420024165
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-453615-to-release-25.05 origin/release-25.05
cd .worktree/backport-453615-to-release-25.05
git switch --create backport-453615-to-release-25.05
git cherry-pick -x 21e867c31050e006ca718fe0013f80d3f8776ec5
```
