From: "Pascal Jungblut" <mail@pascalj.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fmt_10: remove
Date: Thu, 16 Apr 2026 16:05:38 +0000
Message-ID: <510648.patch.3a21d34fa87c@nixpkgs.nixlore.dev>
In-Reply-To: <510648@nixpkgs.nixlore.dev>
References: <510648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510648/commits/3a21d34fa87c18332f1efb4f0e3afad50da42b55
X-GitHub-Login: pascalj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fmt/default.nix | 5 -----
 pkgs/top-level/all-packages.nix            | 1 -
 2 files changed, 6 deletions(-)

diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
index 3b9a89e670f4..f672a1688148 100644
--- a/pkgs/development/libraries/fmt/default.nix
+++ b/pkgs/development/libraries/fmt/default.nix
@@ -81,11 +81,6 @@ in
     ];
   };
 
-  fmt_10 = generic {
-    version = "10.2.1";
-    hash = "sha256-pEltGLAHLZ3xypD/Ur4dWPWJ9BGVXwqQyKcDWVmC3co=";
-  };
-
   fmt_11 = generic {
     version = "11.2.0";
     hash = "sha256-sAlU5L/olxQUYcv8euVYWTTB8TrVeQgXLHtXy8IMEnU=";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1a09c77b2e54..df92035a197e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6261,7 +6261,6 @@ with pkgs;
 
   inherit (callPackages ../development/libraries/fmt { })
     fmt_9
-    fmt_10
     fmt_11
     fmt_12
     ;
