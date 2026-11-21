From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpgme: 2.2.0 -> 2.3.1
Date: Sat, 21 Nov 2026 05:23:11 +0000
Message-ID: <590854.c7057879204@nixpkgs.nixlore.dev>
In-Reply-To: <590854@nixpkgs.nixlore.dev>
References: <590854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590854#issuecomment-7057879204
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-590854-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-590854-to-staging-26.05
git switch --create backport-590854-to-staging-26.05
git cherry-pick -x ff4c4c66ad9baf5faa4e713b25deafc041a4e63b 4f1ee3220c37af5c8f20f651052e0ffc35658b7f
```
