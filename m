From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beamPackages: inject cacert trust stores for deps that bundle root CA stores
Date: Wed, 21 Oct 2026 12:57:22 +0000
Message-ID: <576652.c6316602859@nixpkgs.nixlore.dev>
In-Reply-To: <576652@nixpkgs.nixlore.dev>
References: <576652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576652#issuecomment-6316602859
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-576652-to-release-26.05 origin/release-26.05
cd .worktree/backport-576652-to-release-26.05
git switch --create backport-576652-to-release-26.05
git cherry-pick -x 84a7dc6172941a72eb80a459e2fc32e68d011109 af769820752c71bea3f5288d7b7e9be6a8dccf31 38c94b1183f44fb74ce33dae47e1f798280bd59f fdb7d51bd12101fdc6e6c44f3531c104b19a48ee 6f736f3082a1db36d667d0d6b0bd8a7641ccf61a
```
