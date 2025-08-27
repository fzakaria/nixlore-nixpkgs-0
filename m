From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crystal_1_17: init at 1.17.1
Date: Wed, 27 Aug 2025 13:48:48 +0000
Message-ID: <437526.patch.55038b891cc1@nixpkgs.nixlore.dev>
In-Reply-To: <437526@nixpkgs.nixlore.dev>
References: <437526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437526/commits/55038b891cc1b15ab454f9c6b7f21475b9f568b5
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/crystal-lang/crystal/blob/1.17.1/CHANGELOG.md
---
 pkgs/development/compilers/crystal/default.nix | 8 ++++++++
 pkgs/top-level/all-packages.nix                | 1 +
 2 files changed, 9 insertions(+)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index 43b9dd87d97c..3a575396c71b 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -328,5 +328,13 @@ rec {
     doCheck = false;
   };
 
+  crystal_1_17 = generic {
+    version = "1.17.1";
+    sha256 = "sha256-+wHhozPhpIsfQy1Lw+V48zvuWCfXzT4IC9KA1AU/DLw=";
+    binary = binaryCrystal_1_10;
+    llvmPackages = llvmPackages_18;
+    doCheck = false;
+  };
+
   crystal = crystal_1_16;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8cb96150118c..de536168e64d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4745,6 +4745,7 @@ with pkgs;
     crystal_1_11
     crystal_1_14
     crystal_1_15
+    crystal_1_17
     crystal
     ;
 
