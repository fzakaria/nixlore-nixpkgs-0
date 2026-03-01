From: "umbrageodotus" <aestolfo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update GraalVM hashes and URLs to version 25.0.2
Date: Sun, 01 Mar 2026 12:10:20 +0000
Message-ID: <495505.patch.8cbb422a979a@nixpkgs.nixlore.dev>
In-Reply-To: <495505@nixpkgs.nixlore.dev>
References: <495505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495505/commits/8cbb422a979ae93266705f9e7b18cb39bd5d1c27
X-GitHub-Login: umbrageodotus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/graalvm/graalvm-oracle/hashes.nix      | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/graalvm/graalvm-oracle/hashes.nix b/pkgs/development/compilers/graalvm/graalvm-oracle/hashes.nix
index 2a0202554eb6..4a1e7de5e3cc 100644
--- a/pkgs/development/compilers/graalvm/graalvm-oracle/hashes.nix
+++ b/pkgs/development/compilers/graalvm/graalvm-oracle/hashes.nix
@@ -6,20 +6,20 @@
 {
   "25" = {
     "aarch64-linux" = {
-      hash = "sha256-7dd1ZcdlcKbfXzjlPVRSQQLywbHPdO69n1Hn/Bn2Z80=";
-      url = "https://download.oracle.com/graalvm/25/archive/graalvm-jdk-25.0.1_linux-aarch64_bin.tar.gz";
+      hash = "sha256-4OGBBvodhijYuiH1SIZSEdfIYIo0I/eyXLKqTu+avxA=";
+      url = "https://download.oracle.com/graalvm/25/archive/graalvm-jdk-25.0.2_linux-aarch64_bin.tar.gz";
     };
     "x86_64-linux" = {
-      hash = "sha256-1KsCuhAp5jnwM3T9+RwkLh0NSQeYgOGvGTLqe3xDGDc=";
-      url = "https://download.oracle.com/graalvm/25/archive/graalvm-jdk-25.0.1_linux-x64_bin.tar.gz";
+      hash = "sha256-r1RbG8EuzSSlupXiNw2iFj6HxM8TmRpILVsXa/QWXBI=";
+      url = "https://download.oracle.com/graalvm/25/archive/graalvm-jdk-25.0.2_linux-x64_bin.tar.gz";
     };
     "x86_64-darwin" = {
       hash = "sha256-p2LKHZoWPjJ5C5KG869MFjaXKf8nmZ2NurYNe+Fs/y8=";
       url = "https://download.oracle.com/graalvm/25/archive/graalvm-jdk-25.0.1_macos-x64_bin.tar.gz";
     };
     "aarch64-darwin" = {
-      hash = "sha256-Gd/UmtES5ubCve3FB8aFm/ISlPpMFk8b5nDUacZbeZM=";
-      url = "https://download.oracle.com/graalvm/25/archive/graalvm-jdk-25.0.1_macos-aarch64_bin.tar.gz";
+      hash = "sha256-SFhKpa4PTfCI1j2nv99BWFjqNAc4X7T1WbxNfhswAVE=";
+      url = "https://download.oracle.com/graalvm/25/archive/graalvm-jdk-25.0.2_macos-aarch64_bin.tar.gz";
     };
   };
   "17" = {
