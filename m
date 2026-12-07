From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtorch-bin: 2.9.0 -> 2.9.1
Date: Mon, 07 Dec 2026 22:28:54 +0000
Message-ID: <598979.patch.86f7d850bd69@nixpkgs.nixlore.dev>
In-Reply-To: <598979@nixpkgs.nixlore.dev>
References: <598979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598979/commits/86f7d850bd69ccd598f740ba015588afec69e7f5
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 .../by-name/li/libtorch-bin/binary-hashes.nix | 20 +++++++++----------
 pkgs/by-name/li/libtorch-bin/package.nix      |  2 +-
 2 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/li/libtorch-bin/binary-hashes.nix b/pkgs/by-name/li/libtorch-bin/binary-hashes.nix
index 94b37ea729a6..a5ee08999127 100644
--- a/pkgs/by-name/li/libtorch-bin/binary-hashes.nix
+++ b/pkgs/by-name/li/libtorch-bin/binary-hashes.nix
@@ -1,20 +1,20 @@
 version:
 builtins.getAttr version {
-  "2.9.0" = {
+  "2.9.1" = {
     aarch64-darwin-cpu = {
-      name = "libtorch-macos-arm64-2.9.0.zip";
-      url = "https://download.pytorch.org/libtorch/cpu/libtorch-macos-arm64-2.9.0.zip";
-      hash = "sha256-inwzvGPPKK6KVBoMijpXVKV+V3QcmQbBhYdFlZbZ/ho=";
+      name = "libtorch-macos-arm64-2.9.1.zip";
+      url = "https://download.pytorch.org/libtorch/cpu/libtorch-macos-arm64-2.9.1.zip";
+      hash = "sha256-qcoId3GU8oIMhFryRgQDCWvQGchg+pFArnfPcce6voc=";
     };
     x86_64-linux-cpu = {
-      name = "libtorch-shared-with-deps-2.9.0-cpu.zip";
-      url = "https://download.pytorch.org/libtorch/cpu/libtorch-shared-with-deps-2.9.0%2Bcpu.zip";
-      hash = "sha256-GrfTahXLCOeMQD07+yEU4K6WCbmQMjv0GXc+EMS95e0=";
+      name = "libtorch-shared-with-deps-2.9.1-cpu.zip";
+      url = "https://download.pytorch.org/libtorch/cpu/libtorch-shared-with-deps-2.9.1%2Bcpu.zip";
+      hash = "sha256-BZnDdUZ/lYteHJFc2TykfdVkPwo5VhGebz+bOAGiSnA=";
     };
     x86_64-linux-cuda = {
-      name = "libtorch-shared-with-deps-2.9.0-cu130.zip";
-      url = "https://download.pytorch.org/libtorch/cu130/libtorch-shared-with-deps-2.9.0%2Bcu130.zip";
-      hash = "sha256-u8l7JIy2rdk6nxv6UxNmFcfOVcpjvZnIEr5CczVNRDQ=";
+      name = "libtorch-shared-with-deps-2.9.1-cu130.zip";
+      url = "https://download.pytorch.org/libtorch/cu130/libtorch-shared-with-deps-2.9.1%2Bcu130.zip";
+      hash = "sha256-PtjzeqJAdcew3ck5mtbOUF/ZmQU+eWqQr1AeGFsK6lk=";
     };
   };
 }
diff --git a/pkgs/by-name/li/libtorch-bin/package.nix b/pkgs/by-name/li/libtorch-bin/package.nix
index ac54b6eb455e..f15098417db2 100644
--- a/pkgs/by-name/li/libtorch-bin/package.nix
+++ b/pkgs/by-name/li/libtorch-bin/package.nix
@@ -22,7 +22,7 @@ let
   # this derivation. However, we should ensure on version bumps
   # that the CUDA toolkit for `passthru.tests` is still
   # up-to-date.
-  version = "2.9.0";
+  version = "2.9.1";
   device = if cudaSupport then "cuda" else "cpu";
   srcs = import ./binary-hashes.nix version;
   unavailable = throw "libtorch is not available for this platform";
