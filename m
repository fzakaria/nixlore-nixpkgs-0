From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] djot-js: 0.3.1 -> 0.3.2, adopt
Date: Tue, 18 Nov 2025 18:33:22 +0000
Message-ID: <461044.c3549051545@nixpkgs.nixlore.dev>
In-Reply-To: <461044@nixpkgs.nixlore.dev>
References: <461044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461044#issuecomment-3549051545
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-461044-to-release-25.05 origin/release-25.05
cd .worktree/backport-461044-to-release-25.05
git switch --create backport-461044-to-release-25.05
git cherry-pick -x a7412a30e3200bf100c351b5533c063a90372391 c80f82f9140ba8b46aa64142ce931906245af42c bbc72440900417e3f7c41060acddb2c0f9fbe02e
```
