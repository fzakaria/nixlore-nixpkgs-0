From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.relay: 0.40.0 -> 0.61.0
Date: Sat, 12 Sep 2026 21:43:17 +0000
Message-ID: <562701.patch.b1529dbfaf64@nixpkgs.nixlore.dev>
In-Reply-To: <562701@nixpkgs.nixlore.dev>
References: <562701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562701/commits/b1529dbfaf648b7bcfe0e96f5e96a0cc7ee084cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../php-packages/relay/default.nix            | 32 +++++++++----------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/php-packages/relay/default.nix b/pkgs/development/php-packages/relay/default.nix
index 52c9e145f39e..194d29dfbfc8 100644
--- a/pkgs/development/php-packages/relay/default.nix
+++ b/pkgs/development/php-packages/relay/default.nix
@@ -16,36 +16,36 @@
 }:
 
 let
-  version = "0.40.0";
+  version = "0.61.0";
   hashes = {
     "aarch64-darwin" = {
       platform = "darwin-arm64";
       hash = {
-        "8.1" = "sha256-pwqus2P17DirEGqwbe5CqlIZ+InPrIHbUUbcgLli8rc=";
-        "8.2" = "sha256-IeoOYVnp0sWD+Ww/d8DwDemqXv/6neEWE3g2txHEuEg=";
-        "8.3" = "OQAErtNtCIpNmz2YbfhLJ9ueH7mhZa6j1YtcuH00Ob8=";
-        "8.4" = "sha256-WP283JJfXQTnfbnyLfs0j8IIcdDGflCFtV0WxBV/JLU=";
-        "8.5" = "0zH1RD2Uq5uG4TnUsYzsYgUdUshsKNU0kzbdNG77sd8=";
+        "8.1" = "sha256-z7Pl+9Ce+kpDIdOrU0r6bqRFRuZL1mC8uirgvgQH4g4=";
+        "8.2" = "sha256-t5qQ4AV27O2MkbuKRuT8SAymQTnlXHEgZI7ROTUcr6Y=";
+        "8.3" = "uOuyj/gDdRD/L6vstyqBZ7N/asPiuySas7C04OrTuBU=";
+        "8.4" = "sha256-p1ctc4CM+ZbKl4aSdcZovy3ZRjzps/ugtmXNcr+UoHY=";
+        "8.5" = "87RNGFoFKueyjpZJEtsFoqEFfyd4ajQ7SEgqtmN5XR8=";
       };
     };
     "aarch64-linux" = {
       platform = "debian-aarch64+libssl3";
       hash = {
-        "8.1" = "sha256-r6rV05ZLsi2SvFqONtYk2IIrkdbTZqsClruTMpcOOas=";
-        "8.2" = "sha256-SsHqRS3Bq4N10c06zEoVZXTv5+bfkcDgCRdntcoyD/k=";
-        "8.3" = "sha256-yQunez9xOyhGYqFKHKWtdK8BiGPz3JIyDnsfqGthIYs=";
-        "8.4" = "bC/67qQxe/Zy027r8c7tWr6S6Seeh+lbjYEl+cE7HNw=";
-        "8.5" = "3KWlZxbO8u5hpN/PsKzgCbNUhWHb56SqgNwTL8iHtSs=";
+        "8.1" = "sha256-Le3zp4h4afO3YI0rnQbRt9mMKybj6BArei9vtVg48jA=";
+        "8.2" = "sha256-DzVPhfpF2mKD5Wsqi/ZzN+wj4twO529hteneHWUHW+I=";
+        "8.3" = "sha256-cPx6Nb8aD0iCbWmT7RbHmScNGGUAR75auh6kiVKFc1Q=";
+        "8.4" = "QPM9BQ7e+4IBPtu5lLY4vVQ0kdWIFw7/+bp6jl2kOOw=";
+        "8.5" = "8OOHdjJJe6CHuRwYNVbF3X0uY4GVTIPCtgDBPx9KiHM=";
       };
     };
     "x86_64-linux" = {
       platform = "debian-x86-64+libssl3";
       hash = {
-        "8.1" = "sha256-KgyAPCLLtmeMa5X3Akuf0nR51aSQS6+RpNYO3U4Zdp0=";
-        "8.2" = "sha256-zSl141iQ3Vfb5JmeRacFZhBcfEKQuW9rld9O2c8HRvU=";
-        "8.3" = "sha256-kdd4k6xdbbNuIk/DBTufxqH8j+4Z2xgzG4Z/c7PfKFs=";
-        "8.4" = "jteJPpdxFSBljS81Jn9x6cLLn3iLVpqeGb3qecWFw4c=";
-        "8.5" = "uFZj/cDsd6LhIeaj3IdB3Kl9btnkS/eEVfLdYhh4Mus=";
+        "8.1" = "sha256-IOksa1pbNIua45k9Fx01XFUh7vTdLVGQML1k1iytFwk=";
+        "8.2" = "sha256-cwR5lBYIDXwKaQ2fBc/NL1bYahakwdg/xOYmmPClbkI=";
+        "8.3" = "sha256-s/bezJBSfeSWhCHnASB14y5VK4EPF54YLrAtoNYHiV8=";
+        "8.4" = "5b9aEf+UphIFesF/tZ6SxAZA2MeajZLlTolAuwFX1gA=";
+        "8.5" = "orU3oMZvrPlaWOE/12NAa4b5q8ejjc+o3KgabVTTLzI=";
       };
     };
   };
