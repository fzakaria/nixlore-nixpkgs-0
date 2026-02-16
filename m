From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvpx: 1.15.2 -> 1.16.0
Date: Mon, 16 Feb 2026 21:31:36 +0000
Message-ID: <485040.c3910599685@nixpkgs.nixlore.dev>
In-Reply-To: <485040@nixpkgs.nixlore.dev>
References: <485040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485040#issuecomment-3910599685
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-485040-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-485040-to-staging-25.11
git switch --create backport-485040-to-staging-25.11
git cherry-pick -x 9674df814d36ece48b7ce5031475fefcebf3ae44
```
