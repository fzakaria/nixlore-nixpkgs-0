From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zgrab2: add changelog to meta
Date: Fri, 05 Dec 2025 02:52:48 +0000
Message-ID: <467981.patch.1103aaad2d7d@nixpkgs.nixlore.dev>
In-Reply-To: <467981@nixpkgs.nixlore.dev>
References: <467981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467981/commits/1103aaad2d7d02b209d995ee77654c210e2813f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zg/zgrab2/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/zg/zgrab2/package.nix b/pkgs/by-name/zg/zgrab2/package.nix
index 52d58c09d9cc..51e0bcd47397 100644
--- a/pkgs/by-name/zg/zgrab2/package.nix
+++ b/pkgs/by-name/zg/zgrab2/package.nix
@@ -23,8 +23,8 @@ buildGoModule (finalAttrs: {
 
   meta = {
     description = "Fast Application Layer Scanner";
-    mainProgram = "zgrab2";
     homepage = "https://github.com/zmap/zgrab2";
+    changelog = "https://github.com/zmap/zgrab2/releases/tag/vv${finalAttrs.version}";
     license = with lib.licenses; [
       asl20
       isc
@@ -33,5 +33,6 @@ buildGoModule (finalAttrs: {
       fab
       juliusrickert
     ];
+    mainProgram = "zgrab2";
   };
 })
