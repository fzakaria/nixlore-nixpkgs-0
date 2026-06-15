From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krb5: patch CVE-2026-11850
Date: Mon, 15 Jun 2026 22:36:48 +0000
Message-ID: <531513.c4713032488@nixpkgs.nixlore.dev>
In-Reply-To: <531513@nixpkgs.nixlore.dev>
References: <531513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531513#issuecomment-4713032488
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-531513-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-531513-to-staging-25.11
git switch --create backport-531513-to-staging-25.11
git cherry-pick -x c0ec12aeaec4ce63f60ff9606d286d006c821695
```
