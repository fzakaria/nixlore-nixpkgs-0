From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] docker_29: init at 29.1.2, docker_28: 28.5.1 -> 28.5.2, docker: default to docker_29
Date: Mon, 08 Dec 2025 17:12:13 +0000
Message-ID: <469004.c3628102767@nixpkgs.nixlore.dev>
In-Reply-To: <469004@nixpkgs.nixlore.dev>
References: <469004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469004#issuecomment-3628102767
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-469004-to-release-25.05 origin/release-25.05
cd .worktree/backport-469004-to-release-25.05
git switch --create backport-469004-to-release-25.05
git cherry-pick -x e450bcf54075cf259a63f6b4b3e1a6ee06d0fcbd e298101777a900e930ad020c5993521decea6f66 659491fe0381dd37782b4abe9225f805f3401643 6ff3098d3b2091db6c33ba441614b2098434b979
```
