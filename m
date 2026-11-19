From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.relay: 0.61.0 -> 0.61.1
Date: Thu, 19 Nov 2026 08:13:34 +0000
Message-ID: <590273.patch.7335f804c984@nixpkgs.nixlore.dev>
In-Reply-To: <590273@nixpkgs.nixlore.dev>
References: <590273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590273/commits/7335f804c98446197ed5a5a4e6b8b554b5757733
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../php-packages/relay/default.nix            | 32 +++++++++----------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/php-packages/relay/default.nix b/pkgs/development/php-packages/relay/default.nix
index 194d29dfbfc8..b31d321645b5 100644
--- a/pkgs/development/php-packages/relay/default.nix
+++ b/pkgs/development/php-packages/relay/default.nix
@@ -16,36 +16,36 @@
 }:
 
 let
-  version = "0.61.0";
+  version = "0.61.1";
   hashes = {
     "aarch64-darwin" = {
       platform = "darwin-arm64";
       hash = {
-        "8.1" = "sha256-z7Pl+9Ce+kpDIdOrU0r6bqRFRuZL1mC8uirgvgQH4g4=";
-        "8.2" = "sha256-t5qQ4AV27O2MkbuKRuT8SAymQTnlXHEgZI7ROTUcr6Y=";
-        "8.3" = "uOuyj/gDdRD/L6vstyqBZ7N/asPiuySas7C04OrTuBU=";
-        "8.4" = "sha256-p1ctc4CM+ZbKl4aSdcZovy3ZRjzps/ugtmXNcr+UoHY=";
-        "8.5" = "87RNGFoFKueyjpZJEtsFoqEFfyd4ajQ7SEgqtmN5XR8=";
+        "8.1" = "sha256-9QRkBKQ5p6R9DaiWa5wWjRvzXwVl514Ywt9qN9XhhDk=";
+        "8.2" = "sha256-JI/ibOEMHbZZ6oTFLMWHKoJlfShzssgcPO8aOZOMDl0=";
+        "8.3" = "kyvnlPIuldZa3WmC7eoou7jBrCqi+ZNkvwCl3Yzgwd0=";
+        "8.4" = "sha256-YoOpHY53pPJ4d4dhrM7/OiNEhTlgOCraPxgvOHdxQ+w=";
+        "8.5" = "86WH9u/+5A5qVEbzUbFHbhpoXRXcE7J+UGdDHq6qjYs=";
       };
     };
     "aarch64-linux" = {
       platform = "debian-aarch64+libssl3";
       hash = {
-        "8.1" = "sha256-Le3zp4h4afO3YI0rnQbRt9mMKybj6BArei9vtVg48jA=";
-        "8.2" = "sha256-DzVPhfpF2mKD5Wsqi/ZzN+wj4twO529hteneHWUHW+I=";
-        "8.3" = "sha256-cPx6Nb8aD0iCbWmT7RbHmScNGGUAR75auh6kiVKFc1Q=";
-        "8.4" = "QPM9BQ7e+4IBPtu5lLY4vVQ0kdWIFw7/+bp6jl2kOOw=";
-        "8.5" = "8OOHdjJJe6CHuRwYNVbF3X0uY4GVTIPCtgDBPx9KiHM=";
+        "8.1" = "sha256-Bhlp5sknuwYj89t8ZV5pI4gVC4xtCocfhUp54MSKwQ0=";
+        "8.2" = "sha256-tNriT4trLc0AjOr+4verVQcCj4pNFB0vK5Yp5rbCf/I=";
+        "8.3" = "sha256-IiFXTjC1tGiC7mGulAeX81RU8Pg6U+66ld6ks5mdqcA=";
+        "8.4" = "DFjV43ZhBV7JWtiHSR2btxG8izpH60DplYetyEvKhCQ=";
+        "8.5" = "9x84xOJ3QMC0CP0EyGqA3cOqT8e+vK3hcFrfdnP6lME=";
       };
     };
     "x86_64-linux" = {
       platform = "debian-x86-64+libssl3";
       hash = {
-        "8.1" = "sha256-IOksa1pbNIua45k9Fx01XFUh7vTdLVGQML1k1iytFwk=";
-        "8.2" = "sha256-cwR5lBYIDXwKaQ2fBc/NL1bYahakwdg/xOYmmPClbkI=";
-        "8.3" = "sha256-s/bezJBSfeSWhCHnASB14y5VK4EPF54YLrAtoNYHiV8=";
-        "8.4" = "5b9aEf+UphIFesF/tZ6SxAZA2MeajZLlTolAuwFX1gA=";
-        "8.5" = "orU3oMZvrPlaWOE/12NAa4b5q8ejjc+o3KgabVTTLzI=";
+        "8.1" = "sha256-zkymXwjIITXkoKIUKHtOmTf8Nu+9JCMKGF9sAUQtcEk=";
+        "8.2" = "sha256-S5Tw19mKF1shWHn7+FS63KqEPVh/RpDYOqPYOq5CB0s=";
+        "8.3" = "sha256-tNYh6bzacO1AEvIALML3NJbXJvRtdi7GeQQ4VMkJkaU=";
+        "8.4" = "1FAkSPvs0ykyxRSWtv1nAaY7CSoe200KpnX2y4MuuP0=";
+        "8.5" = "XqzYRp6VimTLfKMCeNGFV2TRM5JgSPeaeaC2iqt2gs0=";
       };
     };
   };
