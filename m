From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ms-ceintl.vscode-language-pack-fr: 1.131.2026090407 -> 1.148.2026120321
Date: Fri, 04 Dec 2026 09:28:18 +0000
Message-ID: <597437.patch.a57bf31103a5@nixpkgs.nixlore.dev>
In-Reply-To: <597437@nixpkgs.nixlore.dev>
References: <597437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597437/commits/a57bf31103a594bb13b0c13168565e9b1716f885
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/language-packs.nix      | 30 +++++++++----------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/language-packs.nix b/pkgs/applications/editors/vscode/extensions/language-packs.nix
index 7d1f64a82247..492d15487275 100644
--- a/pkgs/applications/editors/vscode/extensions/language-packs.nix
+++ b/pkgs/applications/editors/vscode/extensions/language-packs.nix
@@ -13,7 +13,7 @@ let
   buildVscodeLanguagePack =
     {
       language,
-      version ? "1.131.2026090407",
+      version ? "1.148.2026120321",
       hash,
     }:
     buildVscodeMarketplaceExtension {
@@ -41,71 +41,71 @@ in
   # French
   vscode-language-pack-fr = buildVscodeLanguagePack {
     language = "fr";
-    hash = "sha256-4Ss5S6Qr26SzCT2V9MjRNaWfq25vvSHfiOJX1wYK4NA=";
+    hash = "sha256-jCiGBkzCKJGWlsveruRUSkl7mcY5gGeWUn0GqfcOhnQ=";
   };
   # Italian
   vscode-language-pack-it = buildVscodeLanguagePack {
     language = "it";
-    hash = "sha256-SnE4avoYXX1u6u84vgvlQDk/yIPAb6NbnPVRELpjLcA=";
+    hash = "sha256-91Be83I3WSfzVt601zb+cd0p55rhdo9X0LM/+dKAp8o=";
   };
   # German
   vscode-language-pack-de = buildVscodeLanguagePack {
     language = "de";
-    hash = "sha256-sLInJJHtytgQmyL2XsD0P5JwKYeftc7bTqTcdLlO5CE=";
+    hash = "sha256-gN5IpsYp+ARltaJXzOP3rgnA2lo9Gc3gKeVep7UoZ7I=";
   };
   # Spanish
   vscode-language-pack-es = buildVscodeLanguagePack {
     language = "es";
-    hash = "sha256-EaBK5Dug09NfU0p7NviXZN57FbLRIvXJQO5EO6ItA+g=";
+    hash = "sha256-8caJtRCfkn/UWO1fwDNfOanQCHRisqiIcVsV8EAKlN8=";
   };
   # Russian
   vscode-language-pack-ru = buildVscodeLanguagePack {
     language = "ru";
-    hash = "sha256-7hKXmbdzsufEGudgaX4d3Z7/qQSf0FLDEdJ0LvpedY0=";
+    hash = "sha256-9T2gNJgFyD1QRj8EbwDZPad31mOKgSWeNsHHp5VMM3M=";
   };
   # Chinese (Simplified)
   vscode-language-pack-zh-hans = buildVscodeLanguagePack {
     language = "zh-hans";
-    hash = "sha256-C5fytxmwx5iL2v+PPgI8NCL+7/DbVjeav68MMf4X74M=";
+    hash = "sha256-hLIvl8eNLmgqLcEIVSAikEZ1TZsRnwMct+itOC6JD3A=";
   };
   # Chinese (Traditional)
   vscode-language-pack-zh-hant = buildVscodeLanguagePack {
     language = "zh-hant";
-    hash = "sha256-FzZMOgoS0mRbMSvcOmcs4Yi9YJTMH4thWy3qkxUGnGQ=";
+    hash = "sha256-06mVie38GqGDe9+bJG1f4QAjLs7qfNAiG0Z0UaPIoSE=";
   };
   # Japanese
   vscode-language-pack-ja = buildVscodeLanguagePack {
     language = "ja";
-    hash = "sha256-plmz6Q9Q23OQjqe45iHVMxLn2g51HsdK26gyduoZebo=";
+    hash = "sha256-UCURWTtpqtCyLZcws9YmTW6Z5OX7rqOfzGJvlt2m5YI=";
   };
   # Korean
   vscode-language-pack-ko = buildVscodeLanguagePack {
     language = "ko";
-    hash = "sha256-bbfLl+kuBiDHYbD2KQhL9Ys+LYGMTtBczdt6Pm8bY9M=";
+    hash = "sha256-sqOULAvZ5G9t2WcnYPM3HSrmZTVnudEmKP6b2XqDeC0=";
   };
   # Czech
   vscode-language-pack-cs = buildVscodeLanguagePack {
     language = "cs";
-    hash = "sha256-z4LYvyJ/h4Apr7bDh9AvSqWQpF5K0MiycsppxTPQD5E=";
+    hash = "sha256-fDpI8pySc2zHagTD1nFu98yyyqD/i2vQSnuj18+GKXs=";
   };
   # Portuguese (Brazil)
   vscode-language-pack-pt-br = buildVscodeLanguagePack {
     language = "pt-BR";
-    hash = "sha256-wJsu9rEnM3XRjxnmi4w8E9GqgfBH2B2LbhYvA5V+T5E=";
+    hash = "sha256-3lm6QdNtXTirSCxxMoUeVeENc9N2GChreOexWHNDIbE=";
   };
   # Turkish
   vscode-language-pack-tr = buildVscodeLanguagePack {
     language = "tr";
-    hash = "sha256-5FhpCA4STYz0GBLlTNe7EJdbRtVQQ+UgVwTIMkJusUI=";
+    hash = "sha256-XiiXWc0JsDXqwjXRbTRL7w0HJWNLcU2Mfw7eNebd9TQ=";
   };
   # Polish
   vscode-language-pack-pl = buildVscodeLanguagePack {
     language = "pl";
-    hash = "sha256-5NAA4+xT/omDGdVV+pI5Vyh+zaL6UyoSeLo7h8CgnwA=";
+    hash = "sha256-/Bx3n8Cex+2THVaP1OJdgclQ+Wep+7X1548jy1IXqX8=";
   };
   # Pseudo Language
   vscode-language-pack-qps-ploc = buildVscodeLanguagePack {
     language = "qps-ploc";
-    hash = "sha256-GlNEqOug+3iTk6eTsXKoQSr4lkQs5XaYisC7IyZGpyU=";
+    hash = "sha256-mtBfA0BWV1PcRQ20vX1pl2rghFhBnR4gNVz6eRsZEk0=";
   };
 }
