From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] nodePackages.hs-airdrop: drop
Date: Fri, 14 Nov 2025 06:55:00 +0000
Message-ID: <461486.patch.9b84f455ed92@nixpkgs.nixlore.dev>
In-Reply-To: <461486@nixpkgs.nixlore.dev>
References: <461486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461486/commits/9b84f455ed9280b9cc19bcd8cb0631349ee1fade
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/aliases.nix    |  1 +
 .../node-packages/node-packages.json          |  1 -
 .../node-packages/node-packages.nix           | 90 -------------------
 3 files changed, 1 insertion(+), 91 deletions(-)

diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
index 1a3f4a363755..1efad6be57b5 100644
--- a/pkgs/development/node-packages/aliases.nix
+++ b/pkgs/development/node-packages/aliases.nix
@@ -187,6 +187,7 @@ mapAliases {
   gtop = pkgs.gtop; # added 2023-07-31
   gulp = self.gulp-cli; # Added 2025-11-04
   he = throw "'he' has been removed because it was unmaintained upstream"; # Added 2025-11-14
+  hs-airdrop = throw "'hs-airdrop' has been removed because it was unmaintained upstream"; # Added 2025-11-14
   hs-client = pkgs.hsd; # added 2023-08-20
   inherit (pkgs) hsd; # added 2023-08-19
   inherit (pkgs) html-minifier; # added 2023-08-19
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 42793f8c142e..df822fc339e8 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -23,7 +23,6 @@
 , "fkill-cli"
 , "grunt-cli"
 , "gulp-cli"
-, "hs-airdrop"
 , "imapnotify"
 , "js-yaml"
 , "jsdoc"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index a72e28db724d..c7f85e591f31 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -4701,15 +4701,6 @@ let
         sha512 = "V/Hy/X9Vt7f3BbPJEi8BdVFMByHi+jNXrYkW3huaybV/kQ0KJg0Y6PkEMbn+zeT+i+SiKZ/HMqJGIIt4LZDqNQ==";
       };
     };
-    "bcrypto-5.4.0" = {
-      name = "bcrypto";
-      packageName = "bcrypto";
-      version = "5.4.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/bcrypto/-/bcrypto-5.4.0.tgz";
-        sha512 = "KDX2CR29o6ZoqpQndcCxFZAtYA1jDMnXU3jmCfzP44g++Cu7AHHtZN/JbrN/MXAg9SLvtQ8XISG+eVD9zH1+Jg==";
-      };
-    };
     "bencode-0.7.0" = {
       name = "bencode";
       packageName = "bencode";
@@ -4755,15 +4746,6 @@ let
         sha512 = "pbnl5XzGBdrFU/wT4jqmJVPn2B6UHPBOhzMQkY/SPUPB6QtUXtmBHBIwCbXJol93mOpGMnQyP/+BB19q04xj7g==";
       };
     };
-    "bfile-0.2.3" = {
-      name = "bfile";
-      packageName = "bfile";
-      version = "0.2.3";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/bfile/-/bfile-0.2.3.tgz";
-        sha512 = "BhbmCLqDC+u8rPSeB/I8bRC8luQoUt+wD326CECXYXtE5GyTWL/q/OkNp58aH7XEREguEItvqM18s9vXLvg6fw==";
-      };
-    };
     "big-integer-1.6.52" = {
       name = "big-integer";
       packageName = "big-integer";
@@ -5151,15 +5133,6 @@ let
         sha512 = "Z942RysHXmJrhqk88FmKBVq/v5tqmSkDz7p54G/MGyjMnCFFnC79XWNbg+Vta8W6Wb2qtSZTSxIGkJrRpCFEiA==";
       };
     };
-    "brq-0.1.10" = {
-      name = "brq";
-      packageName = "brq";
-      version = "0.1.10";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/brq/-/brq-0.1.10.tgz";
-        sha512 = "iil4TtQWw9Wb2G+mEP0iHqM8Q16mHINJzR5wHTsfKZTtcOVoEGj6yX3ed7yLQ92KR4QO9KjlrlO7/Y7766i7Tw==";
-      };
-    };
     "bs-recipes-1.3.4" = {
       name = "bs-recipes";
       packageName = "bs-recipes";
@@ -5169,15 +5142,6 @@ let
         sha512 = "BXvDkqhDNxXEjeGM8LFkSbR+jzmP/CYpCiVKYn+soB1dDldeU15EBNDkwVXndKuX35wnNUaPd0qSoQEAkmQtMw==";
       };
     };
-    "bsert-0.0.13" = {
-      name = "bsert";
-      packageName = "bsert";
-      version = "0.0.13";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/bsert/-/bsert-0.0.13.tgz";
-        sha512 = "gYzSj8I2lDTKvl4aRSYs2CZIpeJugq7RjGhLRG+Jl//gEW5B2u1MKB6exVCL09FqYj6JRQAAgRwQHMOWvr7A8A==";
-      };
-    };
     "btoa-1.2.1" = {
       name = "btoa";
       packageName = "btoa";
@@ -5358,15 +5322,6 @@ let
         sha512 = "WDtdLmJvAuNNPzByAYpRo2rF1Mmradw6gvWsQKf63476DDXmomT9zUiGypLcG4ibIM67vhAj8jJRdbmEws2Aqw==";
       };
     };
-    "bufio-1.0.7" = {
-      name = "bufio";
-      packageName = "bufio";
-      version = "1.0.7";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/bufio/-/bufio-1.0.7.tgz";
-        sha512 = "bd1dDQhiC+bEbEfg56IdBv7faWa6OipMs/AFFFvtFnB3wAYjlwQpQRZ0pm6ZkgtfL0pILRXhKxOiQj6UzoMR7A==";
-      };
-    };
     "builtin-modules-3.1.0" = {
       name = "builtin-modules";
       packageName = "builtin-modules";
@@ -10623,15 +10578,6 @@ let
         sha512 = "eWv1ds/zAlz+M1ioHsyKJomfY7jbDDPpwSkv14KQj89bycx1nvK5/2Cj/T9g7kzJcX5Bc7Yv22FjfBZS/jl94A==";
       };
     };
-    "goosig-0.10.0" = {
-      name = "goosig";
-      packageName = "goosig";
-      version = "0.10.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/goosig/-/goosig-0.10.0.tgz";
-        sha512 = "+BVVLfxmawAmGVjjJpXzu5LNcFIOfgXgP7kWEyc3qu/xn9RMqbPbNfYDdHBZKfZkDMIO7Q4vD790iNYQAXhoFA==";
-      };
-    };
     "gopd-1.2.0" = {
       name = "gopd";
       packageName = "gopd";
@@ -13800,15 +13746,6 @@ let
         sha512 = "OfCBkGEw4nN6JLtgRidPX6QxjBQGQf72q3si2uvqyFEMbycSFFHwAZeXx6cJgFM9wmLrf9zBwCP3Ivqa+LLZPw==";
       };
     };
-    "loady-0.0.5" = {
-      name = "loady";
-      packageName = "loady";
-      version = "0.0.5";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/loady/-/loady-0.0.5.tgz";
-        sha512 = "uxKD2HIj042/HBx77NBcmEPsD+hxCgAtjEWlYNScuUjIsh/62Uyu39GOR68TBR68v+jqDL9zfftCWoUo4y03sQ==";
-      };
-    };
     "locate-path-5.0.0" = {
       name = "locate-path";
       packageName = "locate-path";
@@ -30696,33 +30633,6 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
-  hs-airdrop = nodeEnv.buildNodePackage {
-    name = "hs-airdrop";
-    packageName = "hs-airdrop";
-    version = "0.10.0";
-    src = fetchurl {
-      url = "https://registry.npmjs.org/hs-airdrop/-/hs-airdrop-0.10.0.tgz";
-      sha512 = "z3H9va3XyqvEG7K6ldUhX47n3TNMtzB9oA/z04SCVwJFk9s6WPbI6Tqkuv4U9obkXtMlwTjVWd5pDO+HZYpzWA==";
-    };
-    dependencies = [
-      sources."bcrypto-5.4.0"
-      sources."bfile-0.2.3"
-      sources."brq-0.1.10"
-      sources."bsert-0.0.13"
-      sources."bufio-1.0.7"
-      sources."goosig-0.10.0"
-      sources."loady-0.0.5"
-    ];
-    buildInputs = globalBuildInputs;
-    meta = {
-      description = "Handshake airdrop redemption";
-      homepage = "https://github.com/handshake-org/hs-airdrop";
-      license = "MIT";
-    };
-    production = true;
-    bypassCache = true;
-    reconstructLock = true;
-  };
   imapnotify = nodeEnv.buildNodePackage {
     name = "imapnotify";
     packageName = "imapnotify";
