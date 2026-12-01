From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlsx: 1.5.0 -> 1.5.1
Date: Tue, 01 Dec 2026 03:18:00 +0000
Message-ID: <595922.patch.3f8d97bb8c45@nixpkgs.nixlore.dev>
In-Reply-To: <595922@nixpkgs.nixlore.dev>
References: <595922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595922/commits/3f8d97bb8c45ced067cd9c02c73bbad604d58d7a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlsx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tl/tlsx/package.nix b/pkgs/by-name/tl/tlsx/package.nix
index d8bca927063b..1b3f2501ff48 100644
--- a/pkgs/by-name/tl/tlsx/package.nix
+++ b/pkgs/by-name/tl/tlsx/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "tlsx";
-  version = "1.5.0";
+  version = "1.5.1";
 
   __structuredAttrs = true;
 
@@ -17,7 +17,7 @@ buildGoModule (finalAttrs: {
     owner = "projectdiscovery";
     repo = "tlsx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kTSgWRmnbYbOOZaXizIINYIw65fWmtHq99VzRTHHV/0=";
+    hash = "sha256-JVX9fNAEhh5kKYllhSRREF4dVFZwpCFC7B23Z/n5da4=";
   };
 
   vendorHash = "sha256-DiSKAGzxRM1qcIj1UTlptE1vfWKIMtzRH71aTVwCio8=";
