From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] wolfssl: drop
Date: Mon, 27 Apr 2026 04:57:17 +0000
Message-ID: <504471.c4324258775@nixpkgs.nixlore.dev>
In-Reply-To: <504471@nixpkgs.nixlore.dev>
References: <504471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504471#issuecomment-4324258775
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-504471-to-release-25.11 origin/release-25.11
cd .worktree/backport-504471-to-release-25.11
git switch --create backport-504471-to-release-25.11
git cherry-pick -x 0ed8424ca33155a261aa2f462e82dd2a21aa49af 255f7cd2d48d31b04df32494c4b27138be885595 7c4031f35c9350468fddc6718f015de414752f01 ebb013106f3ce766e83bbdb925e5fb42c579d047 ac722e11b8c5240a350ba5f85d846586d65f7910 f322bbe86c9f842057905460e570668e08cd42f1 89d326f7a52be496953980a2a45d032605f4a8f2 e337b3ae4f603cf82aa4ab16eeaa3692f5cfcec1 dadb9d4ebc8304ce511b22f2aa8fe33a39e2b3e7 82b9c8879be6a7c77cd51b23160e066c40d0b62f 6fd28ab3b0ede0c39ee6b5592163662266128d30
```
