From: "David Dymko" <dymkod@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goreleaser: 2.20.1 -> 2.20.2
Date: Wed, 02 Dec 2026 01:42:43 +0000
Message-ID: <596372.patch.fa5229e5ffbd@nixpkgs.nixlore.dev>
In-Reply-To: <596372@nixpkgs.nixlore.dev>
References: <596372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596372/commits/fa5229e5ffbd41bb1fda55f5a56d89d641605465
X-GitHub-Login: ddymko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goreleaser/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/goreleaser/package.nix b/pkgs/by-name/go/goreleaser/package.nix
index 866267c6660f..cc9bd246b16d 100644
--- a/pkgs/by-name/go/goreleaser/package.nix
+++ b/pkgs/by-name/go/goreleaser/package.nix
@@ -11,7 +11,7 @@
 }:
 buildGo127Module (finalAttrs: {
   pname = "goreleaser";
-  version = "2.20.1";
+  version = "2.20.2";
 
   __structuredAttrs = true;
 
@@ -19,10 +19,10 @@ buildGo127Module (finalAttrs: {
     owner = "goreleaser";
     repo = "goreleaser";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-JBJI+swqFEEKjb0UVF0LP+jF8PoTPHVZ1DtL0W/z6T8=";
+    hash = "sha256-GDN753/Lx8yNWw1pLIge7UNbxh1ZQLt0/qj3m0actrQ=";
   };
 
-  vendorHash = "sha256-zuYdzZJaYGEUOnwcpCtSAygRU0X30wwBtbE4oK0pS3w=";
+  vendorHash = "sha256-dWjLZnXj/vGs+tcx2MUyHKA5TEZgo5NCZSeUzmQh1sU=";
 
   ldflags = [
     "-s"
