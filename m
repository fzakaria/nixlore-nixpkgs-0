From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/28] icu*: specify meta.identifiers.cpeParts
Date: Wed, 30 Sep 2026 15:15:31 +0000
Message-ID: <568700.patch.cba4a7b97933@nixpkgs.nixlore.dev>
In-Reply-To: <568700@nixpkgs.nixlore.dev>
References: <568700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568700/commits/cba4a7b97933ce497a9248f96b822275817b4bb0
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/icu/make-icu.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/icu/make-icu.nix b/pkgs/development/libraries/icu/make-icu.nix
index b5118f833ba1..0440969b0766 100644
--- a/pkgs/development/libraries/icu/make-icu.nix
+++ b/pkgs/development/libraries/icu/make-icu.nix
@@ -95,6 +95,12 @@ let
         "icu-uc"
       ];
       platforms = lib.platforms.all;
+      identifiers.cpeParts = {
+        vendor = "icu-project";
+        product = "international_components_for_unicode";
+        inherit version;
+        update = "*";
+      };
     };
   };
 
