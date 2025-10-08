From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] androidndkPkgs_29: init at 29.0.14206865
Date: Wed, 08 Oct 2025 21:11:57 +0000
Message-ID: <450068.patch.09404bd64b25@nixpkgs.nixlore.dev>
In-Reply-To: <450068@nixpkgs.nixlore.dev>
References: <450068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450068/commits/09404bd64b2506fcdc2d84a7ec2a218db5d2313e
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/androidndk-pkgs/default.nix | 1 +
 pkgs/top-level/all-packages.nix              | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/androidndk-pkgs/default.nix b/pkgs/development/androidndk-pkgs/default.nix
index 38e8d8798e49..7ae456976cd0 100644
--- a/pkgs/development/androidndk-pkgs/default.nix
+++ b/pkgs/development/androidndk-pkgs/default.nix
@@ -55,4 +55,5 @@ in
 lib.recurseIntoAttrs {
   "27" = makeNdkPkgs "27.0.12077973" pkgs.llvmPackages_18;
   "28" = makeNdkPkgs "28.0.13004108" pkgs.llvmPackages_19;
+  "29" = makeNdkPkgs "29.0.14206865" pkgs.llvmPackages_21;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c5d04515ace3..741b4a23c43a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1715,6 +1715,7 @@ with pkgs;
   androidndkPkgs = androidndkPkgs_27;
   androidndkPkgs_27 = (callPackage ../development/androidndk-pkgs { })."27";
   androidndkPkgs_28 = (callPackage ../development/androidndk-pkgs { })."28";
+  androidndkPkgs_29 = (callPackage ../development/androidndk-pkgs { })."29";
 
   androidsdk = androidenv.androidPkgs.androidsdk;
 
