From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] electron-{source,bin,chromedriver}: updates
Date: Mon, 10 Nov 2025 22:08:43 +0000
Message-ID: <459455.c3514089538@nixpkgs.nixlore.dev>
In-Reply-To: <459455@nixpkgs.nixlore.dev>
References: <459455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459455#issuecomment-3514089538
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-459455-to-release-25.05 origin/release-25.05
cd .worktree/backport-459455-to-release-25.05
git switch --create backport-459455-to-release-25.05
git cherry-pick -x a9b9343a8d9d9266f425d65bb003c7546e7d1aec ba3b5135830839808da6e4852fcab261840ab123 6236808dd4afde2b99d8ff0424e661d1ed1cfe8f 970bc06c618fb9a38dba9648ee5724edd9104a47 cb0c3e390269aa9d5369641da052207ebdf93e82 95d4ec4b47986f7851424a873ea1f78f550aea62 9f5a72b47ed72e3a3b96490fd4384f21adb00426 a1ca1cebe87ae339ed87e3b44f3f2a8d60e83cd4 524a027e88f82d90ef3177612ced9fcb19e90f0f
```
