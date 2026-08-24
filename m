From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.libffi: fix crashes loading the trampoline dylib on macOS 27
Date: Mon, 24 Aug 2026 10:44:33 +0000
Message-ID: <541990.c5394120029@nixpkgs.nixlore.dev>
In-Reply-To: <541990@nixpkgs.nixlore.dev>
References: <541990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541990#issuecomment-5394120029
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-541990-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-541990-to-staging-26.05
git switch --create backport-541990-to-staging-26.05
git cherry-pick -x db6901988d282ba3e309e8bb9260ed90f0261185 31ac410db37503704af446f2cad40811fabe0b04
```
