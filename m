From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradia: fix patch for blueprint-compiler 0.20.4
Date: Wed, 25 Mar 2026 13:43:51 +0000
Message-ID: <502830.r4006804698@nixpkgs.nixlore.dev>
In-Reply-To: <502830@nixpkgs.nixlore.dev>
References: <502830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502830#pullrequestreview-4006804698
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with:
```bash
git fetch upstream master
git fetch r-ryantm auto-update/blueprint-compiler
git fetch claymorwan fix-gradia-blueprint
git switch master && git reset --hard upstream/master
git merge --no-edit r-ryantm/auto-update/blueprint-compiler
git merge --no-edit claymorwan/fix-gradia-blueprint
nix-build -A gradia
```

Tho I think a committer should just add this patch to https://github.com/NixOS/nixpkgs/pull/496793. Thanks for fixing this. I could really use that `blueprint-compiler` bump for `bazaar` :)

Reviewed-by: dtomvan <dtomvan@users.noreply.github.com>
