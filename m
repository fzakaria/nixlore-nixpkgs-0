From: "roosemberth" <roosemberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] git-annex: Remove myself as a maintainer
Date: Tue, 26 Aug 2025 20:27:46 +0000
Message-ID: <437256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437256
X-GitHub-Login: roosemberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can not spend time to maintain this package.

I'm opening this PR against master since other than orphaning a package it has no impact in the current build status or distribution of git-annex. I also edited the generated file containing the actual derivation. If haskell-updates is not rebased or merged afterwards, this file will be overwritten when haskell-updates is merged on master. I'm not sure how that works anymore, so please let me know if I should target haskell-updates instead.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/437256
base-commit: 68b1d1b6e47f6a0a398e6ea92249fd79b0fabbe1
