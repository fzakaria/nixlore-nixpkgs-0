From: "Fijxu" <fijxu@nadeko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] crystal_1_20: init at 1.20.3
Date: Thu, 23 Apr 2026 19:32:51 +0000
Message-ID: <512881.patch.9310c7163808@nixpkgs.nixlore.dev>
In-Reply-To: <512881@nixpkgs.nixlore.dev>
References: <512881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512881/commits/9310c71638081aba20b3cb27a6206dbbe8ed8e39
X-GitHub-Login: Fijxu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/crystal/default.nix | 8 ++++++++
 pkgs/top-level/all-packages.nix                | 1 +
 2 files changed, 9 insertions(+)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index 8be442d9eddc..730212b5d441 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -350,6 +350,14 @@ rec {
     doCheck = false;
   };
 
+  crystal_1_20 = generic {
+    version = "1.20.3";
+    sha256 = "sha256-MSVX0TO9SqXKzradL9McNCBHKpk3Evd+tXED87zEEqo=";
+    binary = binaryCrystal_1_10;
+    llvmPackages = llvmPackages_22;
+    doCheck = false;
+  };
+
   crystal_1_21 = generic {
     version = "1.21.0";
     sha256 = "sha256-QnFj6JIWdfkTLKvqT3R9LwdImwunkLz+YTDVmPtKSzk=";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e12779719948..7d22b76011e5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3102,6 +3102,7 @@ with pkgs;
     crystal_1_17
     crystal_1_18
     crystal_1_19
+    crystal_1_20
     crystal_1_21
     crystal
     ;
