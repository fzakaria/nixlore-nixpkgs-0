From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: clean up 'meta = with' pattern
Date: Wed, 10 Dec 2025 18:02:57 +0000
Message-ID: <469667.patch.cca3b04b44a5@nixpkgs.nixlore.dev>
In-Reply-To: <469667@nixpkgs.nixlore.dev>
References: <469667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469667/commits/cca3b04b44a5c57502fe2440cc3d2114779cc40c
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit was created by a combination of scripts and tools:
- an ast-grep script to prefix things in meta with `lib.`,
- a modified nixf-diagnose / nixf combination to remove unused `with lib;`, and
- regular nixfmt.

Co-authored-by: Wolfgang Walther <walther@technowledgy.de>
---
[nixlore: this commit changes 16918 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/cca3b04b44a5c57502fe2440cc3d2114779cc40c.patch
