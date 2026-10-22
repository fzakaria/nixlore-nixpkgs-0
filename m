From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] swift: 6.4.0 -> 6.4.1
Date: Thu, 22 Oct 2026 01:42:33 +0000
Message-ID: <577150.patch.93c5b94fa6f3@nixpkgs.nixlore.dev>
In-Reply-To: <577150@nixpkgs.nixlore.dev>
References: <577150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577150/commits/93c5b94fa6f3c58c0798b0f020b89f131801bc50
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://forums.swift.org/t/announcing-swift-6-4-1/90029
---
 .../swift/by-name/ll/llvmPackages/package.nix      |  2 +-
 pkgs/development/compilers/swift/sources.json      | 14 +++++++-------
 pkgs/development/compilers/swift/swift-version     |  2 +-
 3 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
index 9e7f80e4b4c2..9d58de6d9f8e 100644
--- a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
+++ b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
@@ -62,7 +62,7 @@ let
           llvmPackages = llvmPackages_19;
           patchOverrides = basePatchOverrides;
         };
-        "6.4.0" = {
+        "6.4.1" = {
           swiftLlvmVersion = "21.0.0"; # From https://github.com/swiftlang/swift/blob/swift-$swiftVersion-RELEASE/utils/build_swift/build_swift/defaults.py#L51
           llvmVersion = "21.1.6"; # From https://github.com/swiftlang/llvm-project/blob/swift-$swiftVersion-RELEASE/cmake/Modules/LLVMVersion.cmake
           llvmPackages = llvmPackages_21;
diff --git a/pkgs/development/compilers/swift/sources.json b/pkgs/development/compilers/swift/sources.json
index 5ae4313c39e2..25ae3faaffdb 100644
--- a/pkgs/development/compilers/swift/sources.json
+++ b/pkgs/development/compilers/swift/sources.json
@@ -3,19 +3,19 @@
     "hash": "sha256-okJrYhn2LmRNV+Wn/QM1W6yxbt/s1X7L2kmUccxD74o="
   },
   "llvm-project": {
-    "hash": "sha256-EzSgVCdEYtrrC9fjqUVu4ALp8FmtwgLfLzL/pMQKb/4="
+    "hash": "sha256-KeC8IsK+M0bgo1tcjr3A0914B+/F8EQh4eWGv3ZTcck="
   },
   "sourcekit-lsp": {
     "hash": "sha256-/uAkOzNRRFkUC+qYntBytcEcWWBEpH5hsko0LR3Skhs="
   },
   "swift": {
-    "hash": "sha256-X3jFUJiASISZmqVR1aiHF0nDL15fiIupsIUMjOTtBCM="
+    "hash": "sha256-JVuPDwaS/0ZFOA5eC2rd3okNg2iSleYtf+NELVNVMzs="
   },
   "swift-build": {
-    "hash": "sha256-LWsynfSRHsDD7YLUyRJwbSejHYQZsAi6h3b8eB6DRYw="
+    "hash": "sha256-ilPPufxKmi5xnTTgmWezkCHds35I15dd3oItaGsB7CE="
   },
   "swift-corelibs-foundation": {
-    "hash": "sha256-6CfeV+h9/o/o5rQIirbO4FvvD5qvr/b/BhCeN2OITGk="
+    "hash": "sha256-T8QBCTBKLCSPrpTc+M59pDpvHEQIHzak7kJsg58D9jU="
   },
   "swift-corelibs-libdispatch": {
     "hash": "sha256-PMm98aW2yJsUDysZ0CJFRyZ8/UZ5uJ14UytQ9KNBUeE="
@@ -43,7 +43,7 @@
     "hash": "sha256-PG9BZPzK13jw8XeVbcgzxYTlc9UJhKheXPDRm8NheEM="
   },
   "swift-format": {
-    "hash": "sha256-cn7YyQHXsphl1M4kv0mo0F/G9pH8BVBMPtZWPkqIGTk=",
+    "hash": "sha256-rGNfrfAsAAjF8gp4gU8SJ4RPD4v253JSfEZcwJD39Wo=",
     "swiftpmDeps": {
       "hash": "sha256-p4YCMFzNL43AE36YJyRVwrx6z06HCUH0BRQ4dJsneic="
     }
@@ -61,13 +61,13 @@
     "hash": "sha256-gTCzlvrrQhTsl9FI04nU9vkv7ZB2kEGz487r+r+0w40="
   },
   "swift-package-manager": {
-    "hash": "sha256-Gu5NFuowFzdZuj/qraR3RjBFCsrvDWjGoiSNYHJTY5g="
+    "hash": "sha256-scAXplKD/HzYQayRuHeqQOmxqOj8yjsJlz/KGOsT7hE="
   },
   "swift-syntax": {
     "hash": "sha256-qRs7x0c8RSIC7yXjUDnF6HaEhkWsXPeAoLa9Tc538cI="
   },
   "swift-testing": {
-    "hash": "sha256-xxXEcYf89+gbO1IQgaqQCXZ5he9apihTRe/PMaaDI7g="
+    "hash": "sha256-AmtAyRw4sKhMxp5L+B0h8fNyFobpXn/qzodkmDMPjm0="
   },
   "swift-tools-protocols": {
     "hash": "sha256-qhBb54P5aJ/BB1dEQcy78crxV/jGld25jNsusq3pVMw="
diff --git a/pkgs/development/compilers/swift/swift-version b/pkgs/development/compilers/swift/swift-version
index 19b860c1872d..4c77920fd2c5 100644
--- a/pkgs/development/compilers/swift/swift-version
+++ b/pkgs/development/compilers/swift/swift-version
@@ -1 +1 @@
-6.4.0
+6.4.1
