From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_22: 22.22.1 -> 22.22.2
Date: Tue, 24 Mar 2026 21:47:32 +0000
Message-ID: <503152.c4121619734@nixpkgs.nixlore.dev>
In-Reply-To: <503152@nixpkgs.nixlore.dev>
References: <503152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503152#issuecomment-4121619734
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-503152-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-503152-to-staging-25.11
git switch --create backport-503152-to-staging-25.11
git cherry-pick -x c8aca3c231b6b39f945fae8c18cee5d7e786117a
```
