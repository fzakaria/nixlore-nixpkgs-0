From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: clean up 'meta = with' pattern
Date: Mon, 15 Sep 2025 03:00:11 +0000
Message-ID: <443046.patch.567e8dfd8edd@nixpkgs.nixlore.dev>
In-Reply-To: <443046@nixpkgs.nixlore.dev>
References: <443046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443046/commits/567e8dfd8eddc5468e6380fc563ab8a27422ab1d
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit was created by a combination of scripts and tools:
- an ast-grep script to prefix things in meta with `lib.`,
- a modified nixf-diagnose / nixf combination to remove unused `with
lib;`, and
- regular nixfmt.

Co-authored-by: Wolfgang Walther <walther@technowledgy.de>
---
[nixlore: this commit changes 16759 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/567e8dfd8eddc5468e6380fc563ab8a27422ab1d.patch
