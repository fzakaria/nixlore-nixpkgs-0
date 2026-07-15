From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gcc: update to 14.4 and 15.3, cleanup patches on darwin
Date: Wed, 15 Jul 2026 05:24:01 +0000
Message-ID: <531338.c4977149443@nixpkgs.nixlore.dev>
In-Reply-To: <531338@nixpkgs.nixlore.dev>
References: <531338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531338#issuecomment-4977149443
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-531338-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-531338-to-staging-26.05
git switch --create backport-531338-to-staging-26.05
git cherry-pick -x 400c70ff320a7ab096db446b7b285bed10b1f6ab 28aa84b9648a1c95e1ee9de77aa2afdd2b2c4406 a61ec3a1137ad29a5302366f792a0f4f275152a8 5e2a83fd87a0a371818e926a8ef3522b95d1d335 572ca369d1f34d887c59c69e43f1d9682420b723 4dcb3edca2e141e55346ae5aff956aa8101e8ad8 7cf1e2d7fdb64248cc5261e10f29fa8467c40d5b 268f6aa7fa687a99e92a3a0d39239d223ffddd36 a75ad61ad2a2e91417099edf7a0efec85698b6a4 48c7a43054e15a8dd477f964435a8452043783af
```
