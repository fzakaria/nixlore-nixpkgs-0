From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] installAgentSkills: init hook and convert various
Date: Sat, 12 Sep 2026 02:33:04 +0000
Message-ID: <558216.c5642891548@nixpkgs.nixlore.dev>
In-Reply-To: <558216@nixpkgs.nixlore.dev>
References: <558216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558216#issuecomment-5642891548
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-558216-to-release-26.05 origin/release-26.05
cd .worktree/backport-558216-to-release-26.05
git switch --create backport-558216-to-release-26.05
git cherry-pick -x 09a3941b6d6c30eca42cd8a31f00ed439807af16 64b034d72de3defe2431d12fceb370f0e27e1daa c9c96ac4ff8cdcf7229665aaceae0702f3792f02 f896ced67104178cb8c9a82834f7f85395cd3369 4e3c8834c51f9777a3fba716fd60687a5e863893 613d063fda1db96e8b907ebb60d1a1793e8be1e9 5c16698680e302fce32a0b28a6b11df0cc581081 59369f752ceaaaece2acdd30f2d1a1160479c69e 6d1c411f17c9266f13e883d9cd17588280e4ffdb 87a4588f09aef573b38ef07d6591a286159f0444 172f42efb7c3caf21c60da30a94b002d20026398
```
