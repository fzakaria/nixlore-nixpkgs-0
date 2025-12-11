From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/release-notes/rl-2605: move corepack_latest from lib-breaking to breaking
Date: Thu, 11 Dec 2025 07:36:05 +0000
Message-ID: <469833.patch.a9b671a9d6ac@nixpkgs.nixlore.dev>
In-Reply-To: <469833@nixpkgs.nixlore.dev>
References: <469833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469833/commits/a9b671a9d6accc759edd94f016e22a170c11d4a3
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes comment https://github.com/NixOS/nixpkgs/pull/455502/files#r2605913138
---
 doc/release-notes/rl-2605.section.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index a0825236d322..6bb40ec3f772 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -9,6 +9,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `corepack_latest` has been removed, as Corepack is no longer distributed with Node.js.
+
 - `spoof` has been removed, as there are many issues upstream with it working on modern OS versions, and it appears to be unmaintained.
 
 - `kanata` now requires `karabiner-dk` version 6.0+ or later.
@@ -41,8 +43,6 @@
 
 ### Breaking changes {#sec-nixpkgs-release-26.05-lib-breaking}
 
-- `corepack_latest` has been removed, as Corepack is no longer distributed with Node.js.
-
 - The `nodejs_latest` alias now points to `nodejs_25` instead of `nodejs_24`.
 
 - `mold` is now wrapped by default.
