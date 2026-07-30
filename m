From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ms-ceintl.vscode-language-pack-fr: 1.129.2026071717 -> 1.131.2026082318
Date: Thu, 30 Jul 2026 23:02:07 +0000
Message-ID: <547577.patch.3c42b7266f21@nixpkgs.nixlore.dev>
In-Reply-To: <547577@nixpkgs.nixlore.dev>
References: <547577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547577/commits/3c42b7266f2169611d55b8d531746db999c3133f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/language-packs.nix      | 28 +++++++++----------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/language-packs.nix b/pkgs/applications/editors/vscode/extensions/language-packs.nix
index 203c411b0b7c..2f95cf7b087f 100644
--- a/pkgs/applications/editors/vscode/extensions/language-packs.nix
+++ b/pkgs/applications/editors/vscode/extensions/language-packs.nix
@@ -13,7 +13,7 @@ let
   buildVscodeLanguagePack =
     {
       language,
-      version ? "1.129.2026071717",
+      version ? "1.131.2026082318",
       hash,
     }:
     buildVscodeMarketplaceExtension {
@@ -41,47 +41,47 @@ in
   # French
   vscode-language-pack-fr = buildVscodeLanguagePack {
     language = "fr";
-    hash = "sha256-00C1nGfJSWIiHlR9ezynZo/4xw/NIcO3RO2xgCj0Nv0=";
+    hash = "sha256-hRVxiSUYuNZpnrcGNbPd/Egvq6843zS/SU1TK1tc9OQ=";
   };
   # Italian
   vscode-language-pack-it = buildVscodeLanguagePack {
     language = "it";
-    hash = "sha256-OHQV5KIYFkvOBpGgBnA+8FG9grKd7+qYgOBX+MDgiXI=";
+    hash = "sha256-BP2XKRojsbtrx04+k9aOVhOpxxxmxcLUXJxbWxa1ogg=";
   };
   # German
   vscode-language-pack-de = buildVscodeLanguagePack {
     language = "de";
-    hash = "sha256-WFK66b38LTe7NKoFONzcYwUZ0V/ZfXoh6lb3zpwOUNw=";
+    hash = "sha256-/2p2KKiWs1CmvE5OHmg5KAx74NBKVkf0bpmxZp3+AO8=";
   };
   # Spanish
   vscode-language-pack-es = buildVscodeLanguagePack {
     language = "es";
-    hash = "sha256-Ocv9CZ9o/MILdPABUwN0KeTPIhnxKjld/ENvvzRpSF4=";
+    hash = "sha256-vfBWmA1tHARNBKg85/A6mISPk4dijxL/+BVbP5oEE64=";
   };
   # Russian
   vscode-language-pack-ru = buildVscodeLanguagePack {
     language = "ru";
-    hash = "sha256-sWD7F41gtMDGe9nLz+lYY5cUHn2V25TMy5svXTCFmLE=";
+    hash = "sha256-egbjXRNSWP7XzZR7VG2BI3ZN+fUw611LV7T8sFrsraw=";
   };
   # Chinese (Simplified)
   vscode-language-pack-zh-hans = buildVscodeLanguagePack {
     language = "zh-hans";
-    hash = "sha256-OQ2RF12MQQzMd3aAMx1/iPTkoiYv2KMMoC7gPErwCK8=";
+    hash = "sha256-rTBMyfbaIoZyTLWQjwN+6KkaAmSjmp9OdSsaDuHoAKk=";
   };
   # Chinese (Traditional)
   vscode-language-pack-zh-hant = buildVscodeLanguagePack {
     language = "zh-hant";
-    hash = "sha256-qmDJ1l23J0DWiPqzhkowYEcW5MuBePZzKNAsIl/D/Ks=";
+    hash = "sha256-P3kDcPK2860gYgd4sYZpb7zSpFFSRLRrSYmZg4fHhew=";
   };
   # Japanese
   vscode-language-pack-ja = buildVscodeLanguagePack {
     language = "ja";
-    hash = "sha256-RqO+OO4wzEc3UQYoWPweXLYMKjNLgwobWzrulREbCmU=";
+    hash = "sha256-uqL5MP74icxDMb8M76bDYirZj3Kpl1sQ4aFOarivwo8=";
   };
   # Korean
   vscode-language-pack-ko = buildVscodeLanguagePack {
     language = "ko";
-    hash = "sha256-g/vsx1OSwwxcIttYUn5OsqdIceqpXMjPX2SXaogdwmw=";
+    hash = "sha256-QjUomQA6bOdy2WY/DJ/p0R3TBg7OD47qocUF4U+7MYE=";
   };
   # Czech
   vscode-language-pack-cs = buildVscodeLanguagePack {
@@ -91,21 +91,21 @@ in
   # Portuguese (Brazil)
   vscode-language-pack-pt-br = buildVscodeLanguagePack {
     language = "pt-BR";
-    hash = "sha256-ojj+3NOv69MY/xMde3OKezJQLOT7iMqCe04uNAE59qo=";
+    hash = "sha256-zl87BxVAHkGYxyagAWJ9XlMvKCXL1hq+jU/npwhhoss=";
   };
   # Turkish
   vscode-language-pack-tr = buildVscodeLanguagePack {
     language = "tr";
-    hash = "sha256-zSbGC6vY2wbWoXdgyvS5z+AOqss8V27h1Nt1uCt8B9c=";
+    hash = "sha256-dfAv6jkKCYN7sQSAoIOMXsQbTWg/xjiJ/XSQKaAhFhI=";
   };
   # Polish
   vscode-language-pack-pl = buildVscodeLanguagePack {
     language = "pl";
-    hash = "sha256-vQhv7Sl228hJ869HM5WQClZ4KHtzYxIhvMUTMpYDJO4=";
+    hash = "sha256-fosL9XQXpAHrOIOWEvvIUdeya7qZit0H04VDcDc/evs=";
   };
   # Pseudo Language
   vscode-language-pack-qps-ploc = buildVscodeLanguagePack {
     language = "qps-ploc";
-    hash = "sha256-KWko5Ce40gs89JRawgqILagr7Qhr5SiNvo60pKZtELo=";
+    hash = "sha256-iG/HXGktg18pHA/AMleOUpn+QzrRmtx+JhR+y0BwVJk=";
   };
 }
