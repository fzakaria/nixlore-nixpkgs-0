From: "David Dymko" <dymkod@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goreleaser: 2.20.0 -> 2.20.1
Date: Thu, 12 Nov 2026 22:51:22 +0000
Message-ID: <587412.patch.5f23f15318b7@nixpkgs.nixlore.dev>
In-Reply-To: <587412@nixpkgs.nixlore.dev>
References: <587412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587412/commits/5f23f15318b708c606cf351cd27fa17f06a2e2ef
X-GitHub-Login: ddymko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goreleaser/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/goreleaser/package.nix b/pkgs/by-name/go/goreleaser/package.nix
index c66baad9ba8f..866267c6660f 100644
--- a/pkgs/by-name/go/goreleaser/package.nix
+++ b/pkgs/by-name/go/goreleaser/package.nix
@@ -11,7 +11,7 @@
 }:
 buildGo127Module (finalAttrs: {
   pname = "goreleaser";
-  version = "2.20.0";
+  version = "2.20.1";
 
   __structuredAttrs = true;
 
@@ -19,10 +19,10 @@ buildGo127Module (finalAttrs: {
     owner = "goreleaser";
     repo = "goreleaser";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-RVuLoFiApR4zYL1qlCtPO8Qm1iRtQVRYAFEUFrmKTXQ=";
+    hash = "sha256-JBJI+swqFEEKjb0UVF0LP+jF8PoTPHVZ1DtL0W/z6T8=";
   };
 
-  vendorHash = "sha256-d/WZfWzUVe2yJEbHuaMAuiJnuOCDsCfcnGFiQcMU954=";
+  vendorHash = "sha256-zuYdzZJaYGEUOnwcpCtSAygRU0X30wwBtbE4oK0pS3w=";
 
   ldflags = [
     "-s"
