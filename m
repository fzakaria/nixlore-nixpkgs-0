From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ms-ceintl.vscode-language-pack-fr: 1.131.2026082318 -> 1.131.2026090407
Date: Sun, 06 Sep 2026 11:49:17 +0000
Message-ID: <560509.patch.f1997474dad3@nixpkgs.nixlore.dev>
In-Reply-To: <560509@nixpkgs.nixlore.dev>
References: <560509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560509/commits/f1997474dad3331d9fa8678356702b3b2dc2006f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/language-packs.nix      | 30 +++++++++----------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/language-packs.nix b/pkgs/applications/editors/vscode/extensions/language-packs.nix
index 2f95cf7b087f..7d1f64a82247 100644
--- a/pkgs/applications/editors/vscode/extensions/language-packs.nix
+++ b/pkgs/applications/editors/vscode/extensions/language-packs.nix
@@ -13,7 +13,7 @@ let
   buildVscodeLanguagePack =
     {
       language,
-      version ? "1.131.2026082318",
+      version ? "1.131.2026090407",
       hash,
     }:
     buildVscodeMarketplaceExtension {
@@ -41,71 +41,71 @@ in
   # French
   vscode-language-pack-fr = buildVscodeLanguagePack {
     language = "fr";
-    hash = "sha256-hRVxiSUYuNZpnrcGNbPd/Egvq6843zS/SU1TK1tc9OQ=";
+    hash = "sha256-4Ss5S6Qr26SzCT2V9MjRNaWfq25vvSHfiOJX1wYK4NA=";
   };
   # Italian
   vscode-language-pack-it = buildVscodeLanguagePack {
     language = "it";
-    hash = "sha256-BP2XKRojsbtrx04+k9aOVhOpxxxmxcLUXJxbWxa1ogg=";
+    hash = "sha256-SnE4avoYXX1u6u84vgvlQDk/yIPAb6NbnPVRELpjLcA=";
   };
   # German
   vscode-language-pack-de = buildVscodeLanguagePack {
     language = "de";
-    hash = "sha256-/2p2KKiWs1CmvE5OHmg5KAx74NBKVkf0bpmxZp3+AO8=";
+    hash = "sha256-sLInJJHtytgQmyL2XsD0P5JwKYeftc7bTqTcdLlO5CE=";
   };
   # Spanish
   vscode-language-pack-es = buildVscodeLanguagePack {
     language = "es";
-    hash = "sha256-vfBWmA1tHARNBKg85/A6mISPk4dijxL/+BVbP5oEE64=";
+    hash = "sha256-EaBK5Dug09NfU0p7NviXZN57FbLRIvXJQO5EO6ItA+g=";
   };
   # Russian
   vscode-language-pack-ru = buildVscodeLanguagePack {
     language = "ru";
-    hash = "sha256-egbjXRNSWP7XzZR7VG2BI3ZN+fUw611LV7T8sFrsraw=";
+    hash = "sha256-7hKXmbdzsufEGudgaX4d3Z7/qQSf0FLDEdJ0LvpedY0=";
   };
   # Chinese (Simplified)
   vscode-language-pack-zh-hans = buildVscodeLanguagePack {
     language = "zh-hans";
-    hash = "sha256-rTBMyfbaIoZyTLWQjwN+6KkaAmSjmp9OdSsaDuHoAKk=";
+    hash = "sha256-C5fytxmwx5iL2v+PPgI8NCL+7/DbVjeav68MMf4X74M=";
   };
   # Chinese (Traditional)
   vscode-language-pack-zh-hant = buildVscodeLanguagePack {
     language = "zh-hant";
-    hash = "sha256-P3kDcPK2860gYgd4sYZpb7zSpFFSRLRrSYmZg4fHhew=";
+    hash = "sha256-FzZMOgoS0mRbMSvcOmcs4Yi9YJTMH4thWy3qkxUGnGQ=";
   };
   # Japanese
   vscode-language-pack-ja = buildVscodeLanguagePack {
     language = "ja";
-    hash = "sha256-uqL5MP74icxDMb8M76bDYirZj3Kpl1sQ4aFOarivwo8=";
+    hash = "sha256-plmz6Q9Q23OQjqe45iHVMxLn2g51HsdK26gyduoZebo=";
   };
   # Korean
   vscode-language-pack-ko = buildVscodeLanguagePack {
     language = "ko";
-    hash = "sha256-QjUomQA6bOdy2WY/DJ/p0R3TBg7OD47qocUF4U+7MYE=";
+    hash = "sha256-bbfLl+kuBiDHYbD2KQhL9Ys+LYGMTtBczdt6Pm8bY9M=";
   };
   # Czech
   vscode-language-pack-cs = buildVscodeLanguagePack {
     language = "cs";
-    hash = "sha256-zAlei2SxawTwDdK3SV0nQ7x99VRgsCg5nJ25w8gnIBc=";
+    hash = "sha256-z4LYvyJ/h4Apr7bDh9AvSqWQpF5K0MiycsppxTPQD5E=";
   };
   # Portuguese (Brazil)
   vscode-language-pack-pt-br = buildVscodeLanguagePack {
     language = "pt-BR";
-    hash = "sha256-zl87BxVAHkGYxyagAWJ9XlMvKCXL1hq+jU/npwhhoss=";
+    hash = "sha256-wJsu9rEnM3XRjxnmi4w8E9GqgfBH2B2LbhYvA5V+T5E=";
   };
   # Turkish
   vscode-language-pack-tr = buildVscodeLanguagePack {
     language = "tr";
-    hash = "sha256-dfAv6jkKCYN7sQSAoIOMXsQbTWg/xjiJ/XSQKaAhFhI=";
+    hash = "sha256-5FhpCA4STYz0GBLlTNe7EJdbRtVQQ+UgVwTIMkJusUI=";
   };
   # Polish
   vscode-language-pack-pl = buildVscodeLanguagePack {
     language = "pl";
-    hash = "sha256-fosL9XQXpAHrOIOWEvvIUdeya7qZit0H04VDcDc/evs=";
+    hash = "sha256-5NAA4+xT/omDGdVV+pI5Vyh+zaL6UyoSeLo7h8CgnwA=";
   };
   # Pseudo Language
   vscode-language-pack-qps-ploc = buildVscodeLanguagePack {
     language = "qps-ploc";
-    hash = "sha256-iG/HXGktg18pHA/AMleOUpn+QzrRmtx+JhR+y0BwVJk=";
+    hash = "sha256-GlNEqOug+3iTk6eTsXKoQSr4lkQs5XaYisC7IyZGpyU=";
   };
 }
