From: "David Dymko" <dymkod@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goreleaser: 2.19.0 -> 2.20.0
Date: Wed, 04 Nov 2026 23:10:13 +0000
Message-ID: <583370.patch.c23f2ff43809@nixpkgs.nixlore.dev>
In-Reply-To: <583370@nixpkgs.nixlore.dev>
References: <583370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583370/commits/c23f2ff43809a9f86708a007bf72b4ea4d00682f
X-GitHub-Login: ddymko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goreleaser/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/goreleaser/package.nix b/pkgs/by-name/go/goreleaser/package.nix
index be759b9593b9..a892e26ab263 100644
--- a/pkgs/by-name/go/goreleaser/package.nix
+++ b/pkgs/by-name/go/goreleaser/package.nix
@@ -10,7 +10,7 @@
 }:
 buildGo127Module (finalAttrs: {
   pname = "goreleaser";
-  version = "2.19.0";
+  version = "2.20.0";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ buildGo127Module (finalAttrs: {
     owner = "goreleaser";
     repo = "goreleaser";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-J0KEUPPWIcV6SVo5qU/Dr+46vK6gNRoK61xRDbGUeX4=";
+    hash = "sha256-RVuLoFiApR4zYL1qlCtPO8Qm1iRtQVRYAFEUFrmKTXQ=";
   };
 
-  vendorHash = "sha256-rl11GsE/lH0IWUhMDoIJKPzmlZOp4PVVVXivtbmc/Fw=";
+  vendorHash = "sha256-d/WZfWzUVe2yJEbHuaMAuiJnuOCDsCfcnGFiQcMU954=";
 
   ldflags = [
     "-s"
