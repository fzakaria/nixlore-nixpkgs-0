From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.mopsa: fix propagated inputs
Date: Wed, 05 Nov 2025 20:26:04 +0000
Message-ID: <458538.c3493224708@nixpkgs.nixlore.dev>
In-Reply-To: <458538@nixpkgs.nixlore.dev>
References: <458538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458538#issuecomment-3493224708
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-458538-to-release-25.05 origin/release-25.05
cd .worktree/backport-458538-to-release-25.05
git switch --create backport-458538-to-release-25.05
git cherry-pick -x 5c644ee904683c3ef96d56dbc448720e0f876540
```
