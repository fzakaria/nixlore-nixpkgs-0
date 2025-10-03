From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] LibreSSL: 4.0.0 -> 4.0.1, 4.1.0 -> 4.1.1, delete unsupported 3.9
Date: Fri, 03 Oct 2025 09:37:13 +0000
Message-ID: <448075.c3364978565@nixpkgs.nixlore.dev>
In-Reply-To: <448075@nixpkgs.nixlore.dev>
References: <448075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448075#issuecomment-3364978565
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-448075-to-release-25.05 origin/release-25.05
cd .worktree/backport-448075-to-release-25.05
git switch --create backport-448075-to-release-25.05
git cherry-pick -x 60d7923ecec0a1db1df48d6df57695ab17156707 a0b7ed298ac2965639eb7eb2f82946d702e47962 2277092388c1d317e05a8948a2657a42db0fbd7b
```
