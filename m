From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virter: 1.5.0 -> 1.5.1
Date: Tue, 24 Nov 2026 19:24:12 +0000
Message-ID: <592687.patch.61a747acbbad@nixpkgs.nixlore.dev>
In-Reply-To: <592687@nixpkgs.nixlore.dev>
References: <592687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592687/commits/61a747acbbad5bfbacc98c408ac7b981b710eedb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/virter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/virter/package.nix b/pkgs/by-name/vi/virter/package.nix
index 1a852d87f87a..a52f0ef0bd88 100644
--- a/pkgs/by-name/vi/virter/package.nix
+++ b/pkgs/by-name/vi/virter/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "virter";
-  version = "1.5.0";
+  version = "1.5.1";
 
   src = fetchFromGitHub {
     owner = "LINBIT";
     repo = "virter";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-S9ttlNCweZ1ax85itmZ9n9m24eFKRO49f6c2xdleJSM=";
+    hash = "sha256-CBqs1+y4AUrrJbQBVonPPc9f90s6xgsymHbnK7FMxw0=";
   };
 
-  vendorHash = "sha256-xIwDD3S5m3Ucc5pzJi9qOGVU2U4ZKJFd0MSb/eN3efU=";
+  vendorHash = "sha256-W+wgIPErxtWbXTiSFQPS7F0h59sy2as0i2Wz4MjPmAM=";
 
   ldflags = [
     "-s"
