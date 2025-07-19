From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] superfile: 1.3.1 -> 1.3.2
Date: Sat, 19 Jul 2025 11:31:31 +0000
Message-ID: <426647.patch.caf79eeda71c@nixpkgs.nixlore.dev>
In-Reply-To: <426647@nixpkgs.nixlore.dev>
References: <426647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426647/commits/caf79eeda71cbe21ae95b4902ea1ec61ff06ba64
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/superfile/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/superfile/package.nix b/pkgs/by-name/su/superfile/package.nix
index 66c8a76d3ab1..f6e0400a997f 100644
--- a/pkgs/by-name/su/superfile/package.nix
+++ b/pkgs/by-name/su/superfile/package.nix
@@ -6,7 +6,7 @@
   writableTmpDirAsHomeHook,
 }:
 let
-  version = "1.3.1";
+  version = "1.3.2";
   tag = "v${version}";
 in
 buildGoModule {
@@ -17,10 +17,10 @@ buildGoModule {
     owner = "yorukot";
     repo = "superfile";
     inherit tag;
-    hash = "sha256-GlPePeINZ6KL3RRqfQQFYsEdd+70bRJcMqMVnUmgo/I=";
+    hash = "sha256-IzdaOJcwi7+8d8QpTLPJwEhffEz4h0Rdv7APOMcnTHw=";
   };
 
-  vendorHash = "sha256-ArsB0B67ymuzxTXfaUuWiRrgVCrZhmGMbJUl2u+thUw=";
+  vendorHash = "sha256-sqt0BzJW1nu6gYAhscrXlTAbwIoUY7JAOuzsenHpKEI=";
 
   ldflags = [
     "-s"
