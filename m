From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] elmPackages: update tests to reflect 0.19.1 -> 0.19.2 update
Date: Wed, 11 Nov 2026 02:27:53 +0000
Message-ID: <586525.patch.c5460cc213a4@nixpkgs.nixlore.dev>
In-Reply-To: <586525@nixpkgs.nixlore.dev>
References: <586525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586525/commits/c5460cc213a44095f9d5779f532325ae2646533a
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* elm-graphql does not build with 0.19.2

* elm-json and elm-xref do not run with 0.19.2

* elm-review requires that "prepare-offline" be re-run
---
 .../compilers/elm/test-project/default.nix    |    22 +-
 .../compilers/elm/test-project/elm.json       |     2 +-
 .../0fb0dbc30f3da4c9a714b3ca1f3bcb1d.js       | 75403 ++++++++++++++++
 .../8cc4413b52d2480b4dd0532f61c850df.js       | 75403 ----------------
 .../elm/test-project/review/elm.json          |     2 +-
 5 files changed, 75419 insertions(+), 75413 deletions(-)
 create mode 100644 pkgs/development/compilers/elm/test-project/nix/elm-stuff/generated-code/jfmengels/elm-review/cli/2.13.4/review-applications/0fb0dbc30f3da4c9a714b3ca1f3bcb1d.js
 delete mode 100644 pkgs/development/compilers/elm/test-project/nix/elm-stuff/generated-code/jfmengels/elm-review/cli/2.13.4/review-applications/8cc4413b52d2480b4dd0532f61c850df.js

[nixlore: this patch is 5531550 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/compilers/elm/test-project/default.nix b/pkgs/development/compilers/elm/test-project/default.nix
diff --git a/pkgs/development/compilers/elm/test-project/elm.json b/pkgs/development/compilers/elm/test-project/elm.json
diff --git a/pkgs/development/compilers/elm/test-project/nix/elm-stuff/generated-code/jfmengels/elm-review/cli/2.13.4/review-applications/0fb0dbc30f3da4c9a714b3ca1f3bcb1d.js b/pkgs/development/compilers/elm/test-project/nix/elm-stuff/generated-code/jfmengels/elm-review/cli/2.13.4/review-applications/0fb0dbc30f3da4c9a714b3ca1f3bcb1d.js
diff --git a/pkgs/development/compilers/elm/test-project/nix/elm-stuff/generated-code/jfmengels/elm-review/cli/2.13.4/review-applications/8cc4413b52d2480b4dd0532f61c850df.js b/pkgs/development/compilers/elm/test-project/nix/elm-stuff/generated-code/jfmengels/elm-review/cli/2.13.4/review-applications/8cc4413b52d2480b4dd0532f61c850df.js
diff --git a/pkgs/development/compilers/elm/test-project/review/elm.json b/pkgs/development/compilers/elm/test-project/review/elm.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/c5460cc213a44095f9d5779f532325ae2646533a.patch
