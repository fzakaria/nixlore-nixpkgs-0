From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] edhm-ui: init at 3.0.63
Date: Wed, 04 Mar 2026 04:40:34 +0000
Message-ID: <482955.c3995227420@nixpkgs.nixlore.dev>
In-Reply-To: <482955@nixpkgs.nixlore.dev>
References: <482955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482955#issuecomment-3995227420
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-482955-to-release-25.11 origin/release-25.11
cd .worktree/backport-482955-to-release-25.11
git switch --create backport-482955-to-release-25.11
git cherry-pick -x 39c5935503b2c0d5be3678f59b84622383ac2325 70e44768a9cfbecd8ca990d0a5193c8e7fd4d4cf d9dbc1f3cde2b2a14ca562ad05968857c140382a
```
