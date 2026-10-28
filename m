From: "Paul Joubert" <paul@trespaul.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: fix search link in Inkscape docs
Date: Wed, 28 Oct 2026 16:01:21 +0000
Message-ID: <580106.patch.d21b1a9ac739@nixpkgs.nixlore.dev>
In-Reply-To: <580106@nixpkgs.nixlore.dev>
References: <580106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580106/commits/d21b1a9ac739b47cd70e4572fb461ccbdeefb908
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/packages/inkscape.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/packages/inkscape.section.md b/doc/packages/inkscape.section.md
index c7316c1bd77b..a51bad90aed9 100644
--- a/doc/packages/inkscape.section.md
+++ b/doc/packages/inkscape.section.md
@@ -3,7 +3,7 @@
 [Inkscape](https://inkscape.org) is a powerful vector graphics editor.
 
 ## Plugins {#inkscape-plugins}
-Inkscape plugins are collected in the [`inkscape-extensions`](https://search.nixos.org/packages?channel=unstable&type=packages&query=cudaPackages) package set.
+Inkscape plugins are collected in the [`inkscape-extensions`](https://search.nixos.org/packages?query=inkscape-extensions) package set.
 To enable them, use an override on `inkscape-with-extensions`:
 
 ```nix
