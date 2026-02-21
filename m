From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cacert: 3.119.1 -> 3.121
Date: Sat, 21 Feb 2026 00:19:47 +0000
Message-ID: <492429.c3937745132@nixpkgs.nixlore.dev>
In-Reply-To: <492429@nixpkgs.nixlore.dev>
References: <492429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492429#issuecomment-3937745132
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-492429-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-492429-to-staging-25.11
git switch --create backport-492429-to-staging-25.11
git cherry-pick -x b972c9e279446bfb4efa7326ef8a2096f856498e
```
