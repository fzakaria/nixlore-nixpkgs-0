From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tsshd: 0.1.9 -> 0.1.11
Date: Sun, 06 Dec 2026 11:07:08 +0000
Message-ID: <594923.c7456358225@nixpkgs.nixlore.dev>
In-Reply-To: <594923@nixpkgs.nixlore.dev>
References: <594923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594923#issuecomment-7456358225
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-594923-to-release-26.11 origin/release-26.11
cd .worktree/backport-594923-to-release-26.11
git switch --create backport-594923-to-release-26.11
git cherry-pick -x 0fdd4ebb4c898360f3fcb1339c453fdc0b7a7cbc e0cf3eb4989023206278cff90d6068551fd35069 0e031df9c6ff132f46756c96e90b3aad6c735952
```
