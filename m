From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: avoid throwing for invalid platforms combinations in CI
Date: Tue, 22 Jul 2025 06:26:32 +0000
Message-ID: <426645.c3101251681@nixpkgs.nixlore.dev>
In-Reply-To: <426645@nixpkgs.nixlore.dev>
References: <426645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426645#issuecomment-3101251681
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-426645-to-release-25.05 origin/release-25.05
cd .worktree/backport-426645-to-release-25.05
git switch --create backport-426645-to-release-25.05
git cherry-pick -x 093e7390f1399c01f82645c1cd4320b22cb52228 e26ecf5c72838aa45ce42c13a7cb89e518e04fc3 f115f69d4778ada8576b9a165d4a3c058daf0dc8 6de5573eb944e5ed9af5c484d2244ba66907e3f9
```
