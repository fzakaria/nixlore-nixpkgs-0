From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.redhat.vscode-xml: remove manual throw
Date: Tue, 22 Jul 2025 06:26:19 +0000
Message-ID: <426884.c3101251198@nixpkgs.nixlore.dev>
In-Reply-To: <426884@nixpkgs.nixlore.dev>
References: <426884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426884#issuecomment-3101251198
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-426884-to-release-25.05 origin/release-25.05
cd .worktree/backport-426884-to-release-25.05
git switch --create backport-426884-to-release-25.05
git cherry-pick -x 833e029d3c15b1e8e6b13ce02d88c47a1a039838
```
