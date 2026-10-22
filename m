From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] swift: 6.4.1 -> 6.4.2
Date: Thu, 22 Oct 2026 01:42:34 +0000
Message-ID: <577150.patch.2da95c469e19@nixpkgs.nixlore.dev>
In-Reply-To: <577150@nixpkgs.nixlore.dev>
References: <577150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577150/commits/2da95c469e19fe702217248523cb018a4b90599a
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://forums.swift.org/t/announcing-swift-6-4-2/90337
---
 .../swift/by-name/ll/llvmPackages/package.nix |  2 +-
 pkgs/development/compilers/swift/sources.json | 20 +++++++++----------
 .../development/compilers/swift/swift-version |  2 +-
 3 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
index 9d58de6d9f8e..73f3e0b2b2a3 100644
--- a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
+++ b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
@@ -62,7 +62,7 @@ let
           llvmPackages = llvmPackages_19;
           patchOverrides = basePatchOverrides;
         };
-        "6.4.1" = {
+        "6.4.2" = {
           swiftLlvmVersion = "21.0.0"; # From https://github.com/swiftlang/swift/blob/swift-$swiftVersion-RELEASE/utils/build_swift/build_swift/defaults.py#L51
           llvmVersion = "21.1.6"; # From https://github.com/swiftlang/llvm-project/blob/swift-$swiftVersion-RELEASE/cmake/Modules/LLVMVersion.cmake
           llvmPackages = llvmPackages_21;
diff --git a/pkgs/development/compilers/swift/sources.json b/pkgs/development/compilers/swift/sources.json
index 25ae3faaffdb..cca09b802c47 100644
--- a/pkgs/development/compilers/swift/sources.json
+++ b/pkgs/development/compilers/swift/sources.json
@@ -3,22 +3,22 @@
     "hash": "sha256-okJrYhn2LmRNV+Wn/QM1W6yxbt/s1X7L2kmUccxD74o="
   },
   "llvm-project": {
-    "hash": "sha256-KeC8IsK+M0bgo1tcjr3A0914B+/F8EQh4eWGv3ZTcck="
+    "hash": "sha256-2lq/gV7CmAqi36rR2cCrj6HgC440Im+M8S5Qkm0KoBU="
   },
   "sourcekit-lsp": {
     "hash": "sha256-/uAkOzNRRFkUC+qYntBytcEcWWBEpH5hsko0LR3Skhs="
   },
   "swift": {
-    "hash": "sha256-JVuPDwaS/0ZFOA5eC2rd3okNg2iSleYtf+NELVNVMzs="
+    "hash": "sha256-73gK29lmLw5g5nxO43gfzRiCMz/Y4DPBLqyzeT6J4AE="
   },
   "swift-build": {
-    "hash": "sha256-ilPPufxKmi5xnTTgmWezkCHds35I15dd3oItaGsB7CE="
+    "hash": "sha256-+wiDLuk+kcm6sXjOAfwz+iN38ccNF74WDEIxelgRVbk="
   },
   "swift-corelibs-foundation": {
-    "hash": "sha256-T8QBCTBKLCSPrpTc+M59pDpvHEQIHzak7kJsg58D9jU="
+    "hash": "sha256-rvWdru7C9LfThJFhP7stFZRD8pN7uReoCx81ccugG54="
   },
   "swift-corelibs-libdispatch": {
-    "hash": "sha256-PMm98aW2yJsUDysZ0CJFRyZ8/UZ5uJ14UytQ9KNBUeE="
+    "hash": "sha256-JdzCl3+H1rwRRvEksMS/kAduidWpGYND4iYGdWG96Bo="
   },
   "swift-corelibs-xctest": {
     "hash": "sha256-eRBwBuC9Wyfib7n+t+hIhbOXmoc4TrdLXsdKC/1XC24="
@@ -40,16 +40,16 @@
     "hash": "sha256-xqzjR+YdhbB8wN6OfzMPDh0lXj//dVd811gBJ3EwNL0="
   },
   "swift-experimental-string-processing": {
-    "hash": "sha256-PG9BZPzK13jw8XeVbcgzxYTlc9UJhKheXPDRm8NheEM="
+    "hash": "sha256-mogaUT7SS33l8wChT3YgDNvRjRQX1aPV2dXJ/pKEhVo="
   },
   "swift-format": {
-    "hash": "sha256-rGNfrfAsAAjF8gp4gU8SJ4RPD4v253JSfEZcwJD39Wo=",
+    "hash": "sha256-V2fhM0b00uKZFd5dBYGDCOy1+Hqtr/QS8aIoI3PHIj8=",
     "swiftpmDeps": {
       "hash": "sha256-p4YCMFzNL43AE36YJyRVwrx6z06HCUH0BRQ4dJsneic="
     }
   },
   "swift-foundation": {
-    "hash": "sha256-0l1v6XrXw6kVFeKVWWAMNEvSJDFrkmAgmTmSZb3MQYw="
+    "hash": "sha256-fD1alB3YjXaNC8l9w4zljAmuy3B3xwu7zFj82ZoxrJU="
   },
   "swift-foundation-icu": {
     "hash": "sha256-+Syca40t4KYTs6Y0qgfntziUebEmHdq1tNNbLau4bwc="
@@ -61,13 +61,13 @@
     "hash": "sha256-gTCzlvrrQhTsl9FI04nU9vkv7ZB2kEGz487r+r+0w40="
   },
   "swift-package-manager": {
-    "hash": "sha256-scAXplKD/HzYQayRuHeqQOmxqOj8yjsJlz/KGOsT7hE="
+    "hash": "sha256-93jh6k8oHqVCNqsChOEv77bdWHiksJmFXDdTBA+Hq58="
   },
   "swift-syntax": {
     "hash": "sha256-qRs7x0c8RSIC7yXjUDnF6HaEhkWsXPeAoLa9Tc538cI="
   },
   "swift-testing": {
-    "hash": "sha256-AmtAyRw4sKhMxp5L+B0h8fNyFobpXn/qzodkmDMPjm0="
+    "hash": "sha256-zCduKN1MKCsPKJyyRZEW/t4lw5LBQrdt31wTn+qstN8="
   },
   "swift-tools-protocols": {
     "hash": "sha256-qhBb54P5aJ/BB1dEQcy78crxV/jGld25jNsusq3pVMw="
diff --git a/pkgs/development/compilers/swift/swift-version b/pkgs/development/compilers/swift/swift-version
index 4c77920fd2c5..a4c853ea2ea6 100644
--- a/pkgs/development/compilers/swift/swift-version
+++ b/pkgs/development/compilers/swift/swift-version
@@ -1 +1 @@
-6.4.1
+6.4.2
