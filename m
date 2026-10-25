From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_gost:_3.3.0_=E2=86=92_3.3.1?=
Date: Sun, 25 Oct 2026 12:38:16 +0000
Message-ID: <578784.patch.a0a6ba215980@nixpkgs.nixlore.dev>
In-Reply-To: <578784@nixpkgs.nixlore.dev>
References: <578784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578784/commits/a0a6ba2159803a8cdd60967a5dea9ffabd3e61e0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7a7f57a4b5c4b8ce4e962bb3a4367531a3edba56)
---
 pkgs/by-name/go/gost/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gost/package.nix b/pkgs/by-name/go/gost/package.nix
index bdc03a19a4f6..08ec0a6c3009 100644
--- a/pkgs/by-name/go/gost/package.nix
+++ b/pkgs/by-name/go/gost/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gost";
-  version = "3.3.0";
+  version = "3.3.1";
 
   src = fetchFromGitHub {
     owner = "go-gost";
     repo = "gost";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+g8YjOuH1WKfEYPLbrKB2YIHnY7HXJv0rQfxiL/jdQI=";
+    hash = "sha256-4c6x4NlAr79o7djGpyuLYg40VH3M3hp9MBQWLfPqzGQ=";
   };
 
-  vendorHash = "sha256-lEPJpOXyPiMbFEbVlMGdhBGRYj5JTx2zun7YmX19r4k=";
+  vendorHash = "sha256-KBOBJVkM2spogyGiLbnZMyZIJLohs1fwrQyKxJEuqnA=";
 
   # Based on ldflags in upstream's .goreleaser.yaml
   ldflags = [
