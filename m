From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libexif: 0.6.25 -> 0.6.26
Date: Thu, 23 Apr 2026 05:33:44 +0000
Message-ID: <509951.c4301955600@nixpkgs.nixlore.dev>
In-Reply-To: <509951@nixpkgs.nixlore.dev>
References: <509951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509951#issuecomment-4301955600
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-509951-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-509951-to-staging-25.11
git switch --create backport-509951-to-staging-25.11
git cherry-pick -x 07f318c8ee924bc70e85499a4d30654826791402
```
