From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] androidndkPkgs_30: init at 30.0.16248370
Date: Fri, 20 Nov 2026 14:23:11 +0000
Message-ID: <590878.patch.d12b0cd53436@nixpkgs.nixlore.dev>
In-Reply-To: <590878@nixpkgs.nixlore.dev>
References: <590878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590878/commits/d12b0cd534368d51ad55aec1b27cc8dc41e416bc
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

announcement: https://groups.google.com/g/android-ndk-announce/c/P3UWFg0jdpE
changelog: https://github.com/android/ndk/wiki/Changelog-r30
---
 pkgs/development/androidndk-pkgs/default.nix | 1 +
 pkgs/top-level/all-packages.nix              | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/androidndk-pkgs/default.nix b/pkgs/development/androidndk-pkgs/default.nix
index 7ae456976cd0..4d82822af9cf 100644
--- a/pkgs/development/androidndk-pkgs/default.nix
+++ b/pkgs/development/androidndk-pkgs/default.nix
@@ -56,4 +56,5 @@ lib.recurseIntoAttrs {
   "27" = makeNdkPkgs "27.0.12077973" pkgs.llvmPackages_18;
   "28" = makeNdkPkgs "28.0.13004108" pkgs.llvmPackages_19;
   "29" = makeNdkPkgs "29.0.14206865" pkgs.llvmPackages_21;
+  "30" = makeNdkPkgs "30.0.16248370" pkgs.llvmPackages_21;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aff1acb42ebf..e9d5d9638678 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1350,6 +1350,7 @@ with pkgs;
   androidndkPkgs_27 = (callPackage ../development/androidndk-pkgs { })."27";
   androidndkPkgs_28 = (callPackage ../development/androidndk-pkgs { })."28";
   androidndkPkgs_29 = (callPackage ../development/androidndk-pkgs { })."29";
+  androidndkPkgs_30 = (callPackage ../development/androidndk-pkgs { })."30";
 
   androidsdk = androidenv.androidPkgs.androidsdk;
 
